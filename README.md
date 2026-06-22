# Botanica Iris — Analyse exploratoire du dataset Iris

> *Derrière chaque pétale, une vérité statistique.*

Projet d'analyse exploratoire de données (EDA) réalisé sous **R**.

## Objectif

Analyser le célèbre dataset **Iris** (150 fleurs, 3 espèces) pour répondre à trois questions :
1. Quelles sont les relations entre les variables ?
2. Peut-on prédire l'espèce d'une fleur à partir de ses mesures ?
3. Comment identifier les valeurs aberrantes ?

## Le dataset

150 observations, 50 par espèce (*setosa*, *versicolor*, *virginica*), décrites par
4 mesures : longueur et largeur des **sépales** et des **pétales**. Aucune valeur manquante.

## Structure du dépôt

```
Project_R1_Nom/
├── scripts/
│   ├── 01_exploration.R      # structure, types, valeurs manquantes
│   ├── 02_statistiques.R     # stats par espèce + corrélations
│   ├── 03_heatmap.R          # heatmap de corrélation
│   ├── 04_distributions.R    # histogrammes + boxplots
│   └── 05_scatter.R          # scatter plot + règle de décision
├── figures/                  # graphiques exportés (.png)
├── rapport/                  # rapport synthétique (.Rmd + .pdf)
└── README.md
```

## Comment exécuter

1. Ouvrir le projet dans RStudio.
2. Installer les packages : `install.packages(c("dplyr", "tidyr", "ggplot2"))`
3. Exécuter les scripts dans l'ordre (01 → 05). Chaque script est autonome.

## Principaux résultats

- **Les pétales sont la clé.** Longueur et largeur de pétale sont corrélées à **0,96**
  et séparent radicalement les espèces.
- **Classification quasi parfaite.** Une règle simple — *longueur de pétale < 2,5 cm →
  setosa* — identifie un tiers du dataset sans aucune erreur.
- **Sépales peu discriminants.** `Sepal.Width` se comporte à part (corrélations faibles/négatives).
- **Valeurs aberrantes** rares (~9/150) et plausibles → conservées.

![Séparation des espèces par les pétales](figures/scatter_regle.png)

## Technologies

R · ggplot2 · dplyr · tidyr · R Markdown

## Auteurs

Assmine AHAMADA | Antuat ABDALLAH | Noémie FERAUD