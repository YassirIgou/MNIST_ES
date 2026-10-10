# MNIST MLP sur STM32 - AIfES

## 1. Objectif

Ce projet porte sur l'intégration d'un réseau de neurones **MLP** entraîné sur **MNIST** dans un microcontrôleur **STM32L4R9**, à l'aide de la bibliothèque **AIfES** et de **STM32CubeIDE**.

L'objectif est d'étudier :

- l'architecture et la complexité du MLP ;
- la réduction de la taille du modèle pour respecter les contraintes mémoire de la STM32 ;
- son intégration avec AIfES et les ressources réellement occupées après compilation ;
- l'accuracy mesurée sur STM32 ;
- les différences avec l'intégration précédente réalisée avec **STM32Cube.AI (X-CUBE-AI)**.

---

## 2. Architecture du MLP

Chaque image MNIST de **28 × 28 pixels** est aplatie en un vecteur de **784 valeurs Float32**. Le réseau fournit **10 sorties**, correspondant aux chiffres de 0 à 9.

Le modèle Keras utilisé pour l'intégration AIfES est :

```python
model_mnist = tf.keras.models.Sequential([
    tf.keras.layers.Input((784,)),
    tf.keras.layers.Dense(128, activation="relu"),
    tf.keras.layers.Dense(64, activation="relu"),
    tf.keras.layers.Dense(10, activation="softmax")
])
```

Architecture :

```text
784 → 128 → 64 → 10
       ReLU  ReLU  Softmax
```

Contrairement au MLP précédemment intégré avec X-CUBE-AI (`784 → 512 → 256 → 128 → 64 → 10`) avec une compression LOW, cette version a été simplifiée afin de diminuer le nombre de paramètres et la mémoire Flash nécessaire.

---

## 3. Analyse des couches


```text
Paramètres : 109 386
MACC Dense théoriques : 109 184
Input      : 1 × 784 Float32
Output     : 1 × 10 Float32
```

Le nombre de MACC présenté ici est la **somme théorique des multiplications-accumulations des couches Dense**, sans compter séparément les activations. Ce n'est pas une mesure de profilage AIfES.

| Couche | MACC Dense | Part des MACC |
|---|---:|---:|
| 784 → 128 | 100 352 | 91,91 % |
| 128 → 64 | 8 192 | 7,50 % |
| 64 → 10 | 640 | 0,59 % |
| **Total** | **109 184** | **100 %** |

La première couche concentre à elle seule **environ 92 % des calculs Dense** et des paramètres du réseau.

---

## 4. Réduction du modèle pour l'intégration AIfES

Le modèle MLP initial utilisé avec X-CUBE-AI comportait **575 050 paramètres** et l'architecture :

```text
784 → 512 → 256 → 128 → 64 → 10
```

Lors de la tentative d'intégration avec AIfES, la compilation a rencontré un dépassement de la mémoire Flash :

```text
AIfES.elf section `.rodata' will not fit in region `FLASH'
region `FLASH' overflowed by 260752 bytes
```

Pour réduire l'occupation mémoire, les couches de 512 et 256 neurones ont été supprimées, ce qui donne :

```text
784 → 128 → 64 → 10
```

| Indicateur | MLP initial | MLP réduit AIfES |
|---|---:|---:|
| Architecture | 784 → 512 → 256 → 128 → 64 → 10 | 784 → 128 → 64 → 10 |
| Paramètres | 575 050 | **109 386** |
| Poids et biais Float32 théoriques | 2 300 200 B | **437 544 B** |
| MACC Dense théoriques | 574 080 | **109 184** |

La réduction du nombre de paramètres est de :

```text
(575 050 − 109 386) / 575 050 × 100 ≈ 80,98 %
```

La taille théorique des paramètres Float32 passe ainsi de **2,19 MiB** à **427,29 KiB**, sans compression des poids. Il s'agit d'une **modification de l'architecture**, et non d'une compression comme le mode `LOW` de STM32Cube.AI.

---

## 5. Intégration avec AIfES dans STM32CubeIDE

Le réseau entraîné sous TensorFlow/Keras est converti en code C compatible avec AIfES, puis intégré au projet STM32CubeIDE.

Le programme utilise notamment :

```c
#include "aifes_f32_fnn.h"
```

L'initialisation et l'inférence s'effectuent avec :

```c
if (aifes_f32_fnn_create_model() != 0)
{
    Error_Handler();
}

/* Après réception des 784 entrées */
aifes_f32_fnn_inference(input_data, output_data);
```

Les entrées et sorties sont stockées dans des tableaux :

```c
float input_data[784];
float output_data[10];
uint8_t output_uart[10];
```

AIfES exécute le modèle sur la STM32 ; un programme Python transmet les images de test et récupère les prédictions par UART.

---

## 6. Occupation mémoire après compilation

La compilation STM32CubeIDE s'est terminée sans erreur ni avertissement :

![Résultat de compilation STM32CubeIDE](images/build.png)

La taille Flash est estimée à partir de `.text + .data`, et la RAM statique à partir de `.data + .bss` :

| Ressource | Calcul | Occupation |
|---|---|---:|
| Flash du programme | 495 168 + 1 340 | **496 508 B = 484,87 KiB** |
| RAM statique | 1 340 + 6 252 | **7 592 B = 7,41 KiB** |

### Résultat du Build Analyzer

![Occupation mémoire dans le Build Analyzer](images/build_analyze.png)


Le programme compilé occupe donc **23,68 % de la Flash disponible**. Les sections statiques de RAM sont placées dans **RAM3** selon la configuration du linker.

### Répartition de la Flash

| Élément | Taille |
|---|---:|
| Paramètres Float32 théoriques | 437 544 B |
| Flash totale du programme compilé | 496 508 B |
| Différence | 58 964 B |

Les paramètres représentent théoriquement environ **88,1 %** de la Flash compilée. La différence comprend notamment le code du programme, AIfES, les composants HAL et d'autres constantes.

---

## 7. Accuracy du MLP AIfES sur STM32

Le modèle intégré est évalué avec le même script Python précédent envoyant des images MNIST à la STM32 par UART. La classe prédite est déterminée à partir de l'indice de la sortie la plus élevée (`argmax`). Les sorties attendues sont codées en *one-hot*.

À la fin, le terminal affiche :

![Accuracy obtenue avec AIfES sur STM32](images/Accuracy.png)

L'accuracy obtenue est donc :

```text
Accuracy MLP AIfES STM32 : 96 % (96 prédictions correctes sur 100)
```

---

## 8. Comparaison avec X-CUBE-AI

La précédente intégration X-CUBE-AI reposait sur un réseau plus grand, conservé grâce à la compression `LOW`. L'intégration AIfES présentée ici repose sur un **réseau réduit**, sans compression équivalente documentée.

| Indicateur | X-CUBE-AI — MLP compressé LOW | AIfES — MLP réduit |
|---|---:|---:|
| Architecture | 784 → 512 → 256 → 128 → 64 → 10 | 784 → 128 → 64 → 10 |
| Paramètres | 575 050 | **109 386** |
| Taille des poids intégrés | 607 528 B | 437 544 B théoriques Float32 |
| Flash totale | 618 848 B | **496 508 B** |
| RAM indiquée | 8 164 B (estimation Cube.AI) | 7 592 B statiques (Build Analyzer) |
| Méthode de réduction | Compression `LOW` | Réduction de l'architecture |
| Accuracy STM32 sur 100 images | 92 % | **96 %** |

La Flash totale mesurée pour le programme AIfES est inférieure d'environ :

```text
618 848 − 496 508 = 122 340 B soit ≈ 19,8 %
```

---

## 10. Synthèse

L'intégration du réseau MLP avec AIfES sur STM32L4R9 a été réalisée en réduisant l'architecture initiale afin de respecter les contraintes de Flash.

Cette expérience montre qu'un MLP MNIST peut être exécuté avec **AIfES sur STM32L4R9** en utilisant environ **485 KiB de Flash** et en atteignant **96 % d'accuracy sur les 100 images testées**.

La principale optimisation réalisée ici est la **réduction du nombre de neurones**, qui diminue d'environ **81 %** le nombre de paramètres par rapport au modèle initial. 
