# MNIST sur systèmes embarqués - STM32

## 1. Présentation du projet

Ce dépôt regroupe les travaux réalisés autour de l'**entraînement, l'optimisation et l'intégration de réseaux de neurones sur un microcontrôleur STM32L4R9**, à partir du jeu de données **MNIST**.

L'objectif est d'étudier les contraintes liées au déploiement de modèles d'IA sur des plateformes matérielles disposant de ressources limitées, notamment en matière de mémoire, de calcul et de précision.

Les travaux portent principalement sur :

- L'entraînement de réseaux de neurones **MLP** et **CNN** avec TensorFlow/Keras.
- L'analyse de leur architecture et de leur complexité.
- L'intégration des modèles sur **STM32L4** avec **STM32Cube.AI (X-CUBE-AI)**.
- L'intégration d'un MLP optimisé avec **AIfES** dans **STM32CubeIDE**.

## 2. Travaux réalisés

### MNIST_STM32 - Intégration avec STM32Cube.AI

Cette partie concerne l'intégration de réseaux MLP et CNN sur microcontrôleur STM32L4 à l'aide de **X-CUBE-AI**.

Les travaux comprennent l'analyse des architectures, l'évaluation des ressources mémoire, la compression des poids du MLP et la validation des prédictions sur STM32.

### MNIST_AIfES - Optimisation et intégration embarquée

Cette partie concerne l'optimisation d'un réseau MLP pour réduire son occupation mémoire et faciliter son déploiement.

Le modèle optimisé a été intégré sur STM32L4R9 avec **AIfES** sur STM32CubeIDE, puis évalué à l'aide d'une communication UART avec Python.

## 3. Organisation du dépôt (branche STM32CubeIDE)

```text
MNIST_ES/
│
├── MNIST_STM32/
│   ├── Model/
│   ├── Reports/
│   ├── ST/
│   ├── emnist.ipynb
│   ├── Communication_STM32.py
│   └── README.md
│
├── MNIST_AIfES/
│   ├── f32/
│   ├── models/
│   ├── images/
│   ├── ST/
│   ├─── emnist.ipynb
│   └── README.md
│
└── README.md
```

### Organisation des branches

| Branche | Contenu |
|---|---|
| `main` | intégration STM32Cube.AI et préparation du projet FPGA/Vitis |
| `STM32CubeIDE` | Intégration du MLP optimisé avec AIfES sur STM32CubeIDE |

La branche `main` constitue la branche principale du dépôt.

La branche `STM32CubeIDE` permet de conserver séparément l'implémentation AIfES sur STM32, tandis que les prochains développements FPGA avec Vitis seront ajoutés à la branche principale.

---

**Projet :** Embedded IA  
**Auteur :** Mohamed Yassir IGOUZOULENE