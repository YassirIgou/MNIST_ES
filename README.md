# MNIST sur systèmes embarqués - µC et FPGA

## 1. Présentation du projet

Ce dépôt regroupe les travaux réalisés autour de l'**entraînement, l'optimisation et l'intégration de réseaux de neurones sur des systèmes embarqués**, à partir du jeu de données **MNIST**.

L'objectif est d'étudier les contraintes liées au déploiement de modèles d'IA sur des plateformes matérielles disposant de ressources limitées, notamment en matière de mémoire, de calcul et de précision.

Les travaux portent principalement sur :

- L'étude de réseaux de neurones **MLP** et **CNN** avec TensorFlow/Keras.
- L'intégration des modèles sur **STM32L4** avec **STM32Cube.AI (X-CUBE-AI)**.
- L'intégration d'un MLP optimisé avec **AIfES** dans **STM32CubeIDE**.
- L'intégration d'un réseau MLP avec **AIfES sur Zynq-7000 (ZedBoard)**, comprenant une première exécution sur le processeur ARM Cortex-A9, puis le développement d'un IP matériel dans la logique programmable du FPGA à l'aide de **Vivado et Vitis**.

## 2. Travaux réalisés

### MNIST_STM32 - Intégration avec STM32Cube.AI

Cette partie concerne l'intégration de réseaux MLP et CNN sur microcontrôleur STM32L4 à l'aide de **X-CUBE-AI**.

Les travaux comprennent l'analyse des architectures, l'évaluation des ressources mémoire, la compression des poids du MLP et la validation des prédictions sur STM32.

### MNIST_AIfES - Intégration sur ZedBoard

Cette partie concerne le déploiement d'un réseau de neurones **MLP** entraîné sur MNIST, à l'aide de la bibliothèque **AIfES** sur la plateforme **ZedBoard (Zynq-7000)**.

Les travaux comprennent :

- L'intégration et l'exécution du modèle AIfES sur le processeur **ARM Cortex-A9**.
- Le développement d'une IP personnalisée `aifes_mac_accel` en **Verilog**.
- Le développement d'un pilote sous **Vitis** et la modification de la bibliothèque AIfES pour permettre l'exécution des MAC sur le FPGA.

L'architecture actuelle permet de déporter les opérations MAC vers le FPGA. Toutefois, les calculs restent séquentiels et nécessitent de nombreux échanges entre l'ARM et l'IP matérielle, ce qui limite les performances.

La validation complète de la précision et la mesure des performances CPU/FPGA restent à approfondir.

## 3. Organisation du dépôt

```text

MNIST_ES/
│
├── MNIST_STM32/
│   ├── Model/
│   ├── Reports/
│   ├── ST/
│   ├── emnist.ipynb
│   └── README.md
│
├── MNIST_AIfES/
│   │
│   ├── AIfES_FPGA_PL/
│   │   ├── AIfES_IP/
│   │   ├── AIfES_ZedBoard/
│   │   ├── vitis/
│   │   ├── Communication_ZedBoard_FPGA.py
│   │   └── test_fpga_ip_no_aifes.c
│   │
│   ├── AIfES_FPGA_PS/
│   │   ├── lab1/
│   │   ├── vitis/
│   │   └── test_fpga_aifes_no_uart.c
│   │
│   ├── f32/
│   │   └── mnist-mlp-5layers-0frozen-pretrained-crossentropy-adam/
│   │
│   ├── images/
│   ├── models/
│   ├── README.md
│   └── emnist.ipynb
│
└── README.md
```

### Organisation des branches

| Branche | Contenu |
|---|---|
| `main` | intégration MLP avec STM32Cube.AI et AIfES sur FPGA |
| `STM32CubeIDE` | Intégration du MLP optimisé avec AIfES sur STM32CubeIDE |

La branche `main` constitue la branche principale du dépôt et regroupe les travaux d'intégration sur STM32 ainsi que les développements ARM/FPGA sur ZedBoard.

La branche `STM32CubeIDE` conserve séparément l'implémentation AIfES sur microcontrôleur STM32.

---

**Projet :** Embedded IA  
**Auteur :** Mohamed Yassir IGOUZOULENE