# MNIST MLP sur FPGA ZedBoard - AIfES

## 1. Objectif

Cette partie du projet consiste à porter l'inférence du réseau de neurones **MLP entraîné sur MNIST** sur une plateforme **Zynq-7000 (ZedBoard)**.

L'objectif est d'étudier l'optimisation des calculs d'inférence en exploitant les ressources matérielles du FPGA.

Le développement repose sur deux étapes :

- **Exécution sur ARM :** intégration du modèle AIfES sur le processeur ARM Cortex-A9 du Zynq afin d'obtenir une référence logicielle.
- **Optimisation matérielle :** développement de l'IP `aifes_mac_accel` dans la logique programmable du FPGA, avec pour objectif de déporter les opérations les plus coûteuses du réseau.

L'objectif final est de comparer l'exécution entièrement logicielle avec une architecture hybride **ARM + FPGA**.

---

## 2. Première intégration : exécution sur ARM avec AIfES

La première version exécute le réseau AIfES directement sur le processeur ARM Cortex-A9 du Zynq.

Le modèle utilisé reprend l'architecture MLP initiale :

```text
784 → 512 → 256 → 128 → 64 → 10
```

Le programme suit quatre étapes :

1. **Chargement de l'entrée :** une image MNIST est directement intégrée dans `input_data`, sous forme de 784 valeurs normalisées.
2. **Création du modèle :** `aifes_f32_fnn_create_model()` initialise la structure du réseau AIfES et ses paramètres.
3. **Inférence :** `aifes_f32_fnn_inference()` exécute successivement les couches Dense, les activations ReLU et la couche Softmax.
4. **Affichage :** les dix sorties sont affichées, elles représentent les scores de classification des chiffres de 0 à 9, la classe prédite correspond à l'indice du score maximal.

---

## 3. Analyse des opérations à optimiser

L'optimisation doit cibler les opérations qui consomment le plus (en temps ou en performance).

Dans un MLP, les opérations dominantes sont généralement celles des couches **Dense**, qui réalisent des produits matrice-vecteur.

Pour chaque neurone :

$$
y_j = b_j + \sum_{i=0}^{N-1} W_{j,i} x_i
$$

Chaque sortie nécessite une série de multiplications et d'accumulations.

Pour rappel, la première couche concentre près de **70 % des opérations MACC** du réseau. Les deux premières couches représentent ensemble environ **92,75 %** des MACC. Elles constituent donc les principales candidates à l'optimisation matérielle.

### Identification de la fonction à optimiser dans AIfES

Pour identifier la fonction à optimiser, nous partons de l'appel d'inférence dans `main.c` :

```c
aifes_f32_fnn_inference(input_data, output_data);
```

Nous suivons ensuite la cascade des appels jusqu'au calcul des couches Dense :

```text
main.c
  └── aifes_f32_fnn_inference()
        └── aialgo_inference_model()
              └── aialgo_forward_model()
                    └── layer_ptr->forward(layer_ptr)
                          └── ailayer_dense_forward()
                                └── layer->linear(...)
                                      └── aimath_f32_default_linear()
```

La fonction `aimath_f32_default_linear()` effectue notamment le calcul suivant :

```c
for (k = 0; k < a->shape[1]; k++)
{
    sum += a_data[i*a->shape[1] + k]
         * b_data[k*b->shape[1] + j];
}
```

Cette boucle réalise les multiplications-accumulations caractéristiques des couches Dense.

L'objectif est de remplacer ce calcul logiciel par **une exécution matérielle utilisant l'IP `aifes_mac_accel`**.

---

## 4. Développement de l'IP `aifes_mac_accel`

L'IP **`aifes_mac_accel`** a été développée afin de préparer le déport des calculs d'AIfES vers la logique programmable du FPGA.

Le processeur ARM reste responsable de l'initialisation du modèle, de l'organisation des couches et de la récupération des résultats.

L'IP intervient uniquement sur les opérations sélectionnées.

L'opération principalement ciblée est la multiplication matrice-vecteur utilisée dans les couches Dense.

L'intégration logicielle devra permettre de transmettre les données nécessaires à l'IP, de déclencher le calcul et de récupérer les résultats pour poursuivre l'inférence AIfES.


### 4.1. Architecture de l'IP

Une première version de l'IP a été développée en Verilog sous Vivado, sous le nom `aifes_mac_accel`.

Cette IP réalise une opération élémentaire de multiplication-accumulation  :

$$
R = A \times B + C
$$

Dans le contexte d'une couche Dense du réseau de neurones, les trois opérandes du MAC correspondent à :

      - A : la valeur d'entrée du neurone, provenant de l'image MNIST ou de la sortie de la couche précédente.

      - B : le poids associé à cette entrée.

      - C : la somme partielle des multiplications-accumulations déjà effectuées pour le neurone courant, initialisée à zéro.

Le résultat **R** devient la nouvelle somme partielle, réutilisée comme opérande **C** lors de l'opération suivante.

Le calcul flottant est réalisé par une IP Xilinx **Floating-Point**, configurée en *Fused Multiply-Add (FMA)*, en simple précision IEEE 754 sur 32 bits.

L'IP personnalisée ne réalise donc pas directement le calcul arithmétique : elle assure la communication et le contrôle de l'opérateur FMA.

### 4.2. Interface AXI4-Lite et registres

L'IP est piloté par le processeur ARM via une interface AXI4-Lite.

| Offset | Registre | Fonction |
|---|---|---|
| `0x00` | A | Premier opérande Float32 |
| `0x04` | B | Deuxième opérande Float32 |
| `0x08` | C | Troisième opérande Float32 |
| `0x0C` | RESULT | Résultat du calcul |
| `0x10` | START | Déclenchement du calcul |
| `0x14` | DONE | Indicateur de fin de calcul |

Le processeur écrit les opérandes, active START, attend DONE, puis lit RESULT. START est ensuite remis à zéro pour préparer une nouvelle opération.

### 4.3. Machine d'états

Le module `controller.v` assure le pilotage de l'IP Xilinx Floating-Point à travers les interfaces AXI4-Stream.

Il reçoit les trois opérandes Float32 provenant des registres AXI4-Lite et déclenche l'opération de multiplication-accumulation.

Le contrôleur est organisé autour d'une machine à états finis (FSM) composée de quatre états :

| État | Fonction |
|---|---|
| `IDLE` | Attente du signal START et mémorisation des opérandes |
| `SEND` | Transmission des opérandes A, B et C |
| `WAIT_RESULT` | Attente du résultat de l'opérateur Floating-Point |
| `DONE` | Conservation du résultat et activation du signal DONE |

### Gestion des interfaces AXI4-Stream

Une difficulté importante concerne la synchronisation des transferts AXI4-Stream.

Les trois opérandes sont transmis sur des canaux indépendants. Chaque transfert doit respecter le mécanisme de synchronisation `TVALID` / `TREADY`.

Le contrôleur utilise donc trois indicateurs :

- `a_sent`
- `b_sent`
- `c_sent`

Ces indicateurs permettent de mémoriser les transferts déjà effectués et d'éviter qu'un opérande soit envoyé plusieurs fois.

Le contrôleur attend que les trois opérandes soient acceptés avant de passer à l'état `WAIT_RESULT`.

Lorsque `s_axis_result_tvalid` est actif et que le contrôleur est prêt à recevoir le résultat, celui-ci est mémorisé dans le registre `result`.

Le signal `done` indique ensuite au processeur ARM que le calcul est terminé.

Cette architecture garantit une synchronisation correcte entre le contrôleur personnalisé et l'IP Floating-Point.

---

## 5. Intégration dans le Block Design Vivado

L'architecture est organisée de la manière suivante :

![Architecture matérielle Zynq avec MAC Float32](images/aifes_block_design.png)

---

## 6. Intégration de l'IP dans Vitis

Après la génération du bitstream sous Vivado, le matériel est exporté vers Vitis afin de développer l'application à exécuter sur le processeur ARM Cortex-A9.

L'application désormais repose sur deux composants :

- Le pilote `aifes_mac_accel.c` / `aifes_mac_accel.h`, responsable des échanges avec l'IP matérielle.
- La bibliothèque AIfES, responsable de l'exécution du réseau de neurones.

### 6.1. Pilote du MAC Float32

Le pilote expose la fonction :

```c
int AIFES_MAC_ACCEL_Compute(float a, float b, float c, float *result);
```

Cette fonction permet de réaliser une opération MAC sur le FPGA depuis le programme C.

Son fonctionnement est le suivant :

1. Conversion des opérandes Float32 en représentations binaires 32 bits.
2. Réinitialisation du registre START.
3. Écriture des opérandes A, B et C dans les registres AXI4-Lite.
4. Activation du registre START.
5. Attente de l'activation du bit DONE.
6. Lecture du résultat Float32.
7. Remise à zéro de START.

### 6.2. Modification de la bibliothèque AIfES

Afin d'intégrer l'IP sans modifier l'architecture du réseau, on adapte directement le fichier :

```text
basic/default/aimath/aimath_f32_default.c
```

La fonction modifiée est :

```c
aimath_f32_default_linear()
```

Cette fonction est utilisée par les couches Dense du réseau AIfES.

Dans sa version d'origine, l'accumulation est effectuée sur le processeur ARM :

```c
sum += input * weight;
```

Dans la version optimisée, cette opération est remplacée par un appel au MAC matériel :

```c
float hw_result = 0.0f;

int status = AIFES_MAC_ACCEL_Compute(input, weight, sum, &hw_result);

sum = hw_result;
```

Chaque résultat du FPGA est réutilisé comme accumulateur pour l'opération suivante.

Le calcul du biais est conservé après la boucle d'accumulation, conformément à l'implémentation initiale d'AIfES.

### 6.3. Sélection CPU ou FPGA

Pour faciliter les comparaisons, une directive de compilation a été ajoutée :

```c
#define AIFES_USE_FPGA_MAC 1
```

Cette directive permet de sélectionner l'implémentation souhaitée :

| Valeur | Mode | Fonctionnement |
|---|---|---|
| `0` | CPU | Calcul des MAC directement sur ARM |
| `1` | FPGA | Appels à l'IP Float32 |

---

## 7. Communication UART PYTHON

**Problème :**

Le calcul FPGA nécessite de nombreux échanges entre le processeur ARM et l'IP.

Une inférence complète contient plusieurs centaines de milliers de MAC.

Le délai de lecture UART initialement fixé à une seconde pouvait donc être insuffisant.

Python risquait de recevoir une réponse vide ou incomplète alors que le FPGA était encore en train de calculer.

**Solution :**

Le protocole UART initial a été conservé mais avec un délai maximal d'inférence de 120 secondes.

La lecture des dix octets de sortie est effectuée progressivement jusqu'à réception complète ou expiration du délai.

Cette modification permet de distinguer une inférence lente d'une réponse UART incomplète.

---

## 8. Limites et perspectives

L'IP développé permet de réaliser des opérations MAC Float32 depuis le processeur ARM et de les intégrer dans le fonctionnement d'AIfES.

Cependant, l'architecture actuelle présente plusieurs limites notamment :

### Absence de parallélisation des neurones

Bien que les opérations MAC soient exécutées matériellement sur le FPGA, l'architecture actuelle ne permet pas de paralléliser les calculs des neurones.

En effet, l'IP `aifes_mac_accel` ne réalise qu'une seule opération multiplication-accumulation à la fois. Pour chaque MAC, le processeur ARM doit transmettre les trois opérandes via AXI4-Lite, déclencher le calcul, attendre le signal DONE, puis récupérer le résultat avant de poursuivre l'accumulation.

Cette architecture entraîne de nombreux échanges entre l'ARM et le FPGA, ce qui peut rendre le temps d'inférence important.

Ce temps d'attente se répercute sur la communication UART : après avoir transmis une image MNIST, la commmunication (via Python) doit attendre la fin de l'inférence avant de recevoir les dix résultats.

Pour cette raison, un timeout de 120 secondes a été prévu dans le programme Python.

Une amélioration possible serait d'utiliser plusieurs unités MAC en parallèle, chacune disposant de son propre accumulateur, afin de calculer simultanément plusieurs neurones. Il serait également intéressant de transférer les données par blocs pour réduire le nombre d'accès AXI4-Lite.

---

## 9. Conclusion

Ce travail a permis d'intégrer un IP personnalisé dans un projet d'inférence MNIST basé sur AIfES et une ZedBoard Zynq-7000.

La bibliothèque AIfES a été modifiée pour permettre l'exécution des opérations MAC sur le FPGA.

La prochaine étape consiste à quantifier les performances, vérifier la précision complète du réseau en mode FPGA et réduire le coût des échanges entre le processeur et la logique programmable.
