# MNIST MLP sur STM32

## 1. Objectif

Ce projet porte sur l'implémentation sur **STM32L4** d'un réseau **MLP** entraîné sur le dataset **MNIST**.

L'objectif est d'analyser :

- l'architecture et la complexité du MLP ;
- son intégration sur STM32Cube.AI ;
- les différences entre le MLP et le CNN MNIST.

---

## 2. Architecture du MLP

Le modèle reçoit une image MNIST `28 × 28` aplatie sous forme d'un vecteur de **784 valeurs** et fournit **10 sorties** correspondant aux classes de 0 à 9.

Le graphe obtenu dans STM32Cube.AI confirme cette architecture :

![Graphe du réseau MLP](Reports/graph.png)

Les blocs `Non Linearity` correspondent aux fonctions d'activation. La dernière non-linéarité correspond au `Softmax` produisant les 10 sorties du réseau.

---

## 3. Analyse des couches

| Couche | Entrée | Sortie | Poids | Biais | Paramètres |
|---|---:|---:|---:|---:|---:|
| Dense 1 | 784 | 512 | 401 408 | 512 | 401 920 |
| Dense 2 | 512 | 256 | 131 072 | 256 | 131 328 |
| Dense 3 | 256 | 128 | 32 768 | 128 | 32 896 |
| Dense 4 | 128 | 64 | 8 192 | 64 | 8 256 |
| Dense 5 | 64 | 10 | 640 | 10 | 650 |
| **Total** | | | | | **575 050** |

STM32Cube.AI confirme le nombre de paramètres :

```text
Paramètres : 575 050
MACC       : 576 160
Input      : 1 × 784 Float32
Output     : 1 × 10 Float32
```

La complexité est principalement concentrée dans les premières couches :

| Partie du réseau | Part des MACC |
|---|---:|
| Première couche | 69,8 % |
| Deuxième couche | 22,8 % |
| Troisième couche | 5,7 % |
| Quatrième couche | 1,4 % |
| Cinquième couche | 0,1 % |

La première couche `784 → 512` contient à elle seule près de **70 % des paramètres du MLP**.

Les deux premières couches représentent donc environ **92,6 % de la complexité du réseau**.

---

## 4. Taille du MLP sans compression

Le MLP contient **575 050** paramètres

Les poids étant initialement stockés en Float32, chaque paramètre occupe 4 octets :

```text
575 050 × 4 = 2 300 200 octets
```

L'analyse STM32Cube.AI sans compression donne :

| Ressource | Occupation |
|---|---:|
| Paramètres | 575 050 |
| MACC | 576 160 |
| Poids | 2 300 200 B = 2,19 MiB |
| Activations | 5 184 B = 5,06 KiB |
| Input | 3 136 B |
| Output | 40 B |
| Runtime Flash | 11 300 B |
| Runtime RAM | 2 980 B |
| **Flash totale** | **2 311 500 B = 2,20 MiB** |
| **RAM totale** | **8 164 B = 7,97 KiB** |

Cette version ne peut pas être intégrée directement sur la cible utilisée.

STM32Cube.AI indique :

```text
Required Ram or Flash size for mnist is bigger than available Ram or Flash
```

Le principal facteur limitant est donc la **Flash nécessaire au stockage des poids**.

---

## 5. Intégration avec compression LOW

Pour rendre l'intégration possible, le modèle est réanalysé avec :

```text
Compression  : LOW
Optimization : BALANCED
Target       : STM32L4
```

La compression ne modifie pas l'architecture :

```text
784 → 512 → 256 → 128 → 64 → 10
```

Le nombre de paramètres et le nombre de MACC restent également identiques :

```text
Paramètres : 575 050
MACC       : 576 160
```

En revanche, la taille des poids est fortement réduite.

| Ressource | Sans compression | Compression LOW |
|---|---:|---:|
| Poids | 2 300 200 B | **607 528 B** |
| Flash totale | 2 311 500 B | **618 848 B** |
| Activations | 5 184 B | 5 184 B |
| RAM totale | 8 164 B | 8 164 B |
| MACC | 576 160 | 576 160 |

La taille des poids passe donc de :

```text
2 300 200 B → 607 528 B
```

soit une réduction de :

```text
73,6 %
```

La Flash totale passe de :

```text
2,20 MiB à 604,34 KiB
```

La taille totale en Flash est ainsi divisée par environ **3,7**.

STM32Cube.AI utilise notamment des poids compressés sur les principales couches Dense. La majorité des opérations est alors de type :

```text
smul_f32_f8
```

La répartition obtenue est :

```text
smul_f32_f8  : 98,3 %
smul_f32_f32 : 1,5 %
autres       : 0,2 %
```

La compression `LOW` permet donc l'intégration du MLP sur la cible sans modifier son architecture.

---

## 6. Accuracy du MLP

### Avant intégration

L'évaluation du MLP dans le notebook donne :

```text
Train accuracy : 0.9913 → 99,13 %
Test accuracy  : 0.9751 → 97,51 %
Test loss      : 0.0942
```

L'accuracy de référence sur les données de test est donc :

```text
Accuracy MLP Python : 97,51 %
```

### Après intégration sur STM32

Le modèle compressé est ensuite exécuté sur STM32 à partir des fichiers :

```text
validation_inputs.npy
validation_outputs.npy
```

Les sorties attendues sont représentées en one-hot.

Exemple à l'itération 100 :

```text
----- Iteration 100 -----

Expected output:
[0. 0. 0. 0. 0. 0. 0. 0. 0. 1.]

Received output:
[0.0, 0.0, 0.0, 0.0, 0.0,
 0.0, 0.0, 0.0, 0.0, 1.0]

Accuracy: 0.92
```

L'accuracy obtenue après intégration est donc :

```text
Accuracy MLP STM32 : 92 %
```

L'écart observé est :

```text
97,51 % - 92 % = 5,51 %
```

Cepandant, l'accuracy STM32 rapportée ici est calculée uniquement sur **100 échantillons**.

---

## 7. Comparaison avec le CNN MNIST

Le CNN MNIST intégré sur la même cible STM32L4 présente les caractéristiques suivantes :

```text
Paramètres  : 6 478
MACC        : 23 874
Poids       : 25 912 B
Flash totale: 40 300 B
RAM totale  : 6 004 B
Compression : aucune
```

Son architecture est beaucoup plus compacte que celle du MLP.

### Comparaison des ressources

| Indicateur | CNN | MLP sans compression | MLP compression LOW |
|---|---:|---:|---:|
| Paramètres | **6 478** | 575 050 | 575 050 |
| MACC / inférence | **23 874** | 576 160 | 576 160 |
| Poids | **25 912 B** | 2 300 200 B | 607 528 B |
| Flash totale | **40 300 B** | 2 311 500 B | 618 848 B |
| RAM totale | **6 004 B** | 8 164 B | 8 164 B |
| Compression | **Aucune** | Non intégrable | **LOW** |

Le MLP possède donc environ **89 fois plus de paramètres que le CNN**.

Le MLP nécessite également environ **24 fois plus de MACC par inférence** que le CNN.

### Poids

```text
CNN sans compression : 25 912 B
MLP sans compression : 2 300 200 B
MLP compression LOW  : 607 528 B
```

Même après compression LOW :

```text
607 528 / 25 912 ≈ 23,4
```

Les poids du MLP restent donc environ **23 fois plus volumineux** que ceux du CNN non compressé.

### Flash totale

```text
CNN sans compression : 40 300 B
MLP compression LOW  : 618 848 B
```

Le rapport est :

```text
618 848 / 40 300 ≈ 15,4
```

Même compressé, le MLP nécessite donc environ **15 fois plus de Flash totale que le CNN**.

### RAM

```text
CNN : 6 004 B
MLP : 8 164 B
```

La différence de RAM est beaucoup moins importante que celle observée pour la Flash.

Le principal désavantage du MLP concerne donc surtout :

- le nombre de paramètres ;
- la taille des poids ;
- l'occupation Flash ;
- le nombre de MACC.

### Accuracy STM32 : CNN vs MLP

La comparaison sur les 100 échantillons donne :

| Modèle | Compression | Accuracy STM32 |
|---|---|---:|
| **CNN** | Aucune | **99 %** |
| **MLP** | LOW | **92 %** |


---

## 8. Synthèse

Les deux réseaux traitent le même problème MNIST sur la même famille de microcontrôleurs STM32L4, mais leur coût d'intégration est très différent.

```text
                         CNN              MLP
------------------------------------------------------
Paramètres             6 478          575 050
MACC                   23 874          576 160
Flash sans comp.       39,36 KiB       2,20 MiB
Flash intégrée         39,36 KiB       604,34 KiB
RAM                     5,86 KiB        7,97 KiB
Compression             Non             LOW
Accuracy STM32          99 %            92 %
```

Le MLP possède environ :

```text
89 × plus de paramètres
24 × plus de MACC
15 × plus de Flash après compression
```

que le CNN.

Le CNN peut être intégré directement **sans compression**, alors que le MLP dépasse initialement les ressources disponibles et nécessite une compression `LOW` réduisant ses poids de **73,6 %**.