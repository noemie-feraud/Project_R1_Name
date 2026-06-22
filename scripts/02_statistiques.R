# Botanica Iris — Étape 2 : Statistiques descriptives

library(dplyr)   # manipulation de données
data(iris)

# 1. Tendance centrale & dispersion, PAR ESPÈCE
# On regroupe par espèce, puis on calcule moyenne et écart-type
# pour les 4 mesures. C'est LA table qui révèle les différences.

stats_especes <- iris %>%
  group_by(Species) %>%
  summarise(
    Petale_Long_moy = mean(Petal.Length),
    Petale_Long_sd  = sd(Petal.Length),
    Petale_Larg_moy = mean(Petal.Width),
    Sepale_Long_moy = mean(Sepal.Length),
    Sepale_Larg_moy = mean(Sepal.Width)
  )

print(stats_especes)

# INTERPRÉTATION (stats par espèce) :
#    Les pétales séparent radicalement les 3 espèces (1,46 / 4,26 / 5,55 cm).
#    setosa est la plus homogène (sd=0,17) et, fait notable, possède les
#    sépales les plus larges (3,43) - sa seule mesure dominante.
#    Les sépales discriminent beaucoup moins que les pétales.

# 2. Vue détaillée : médiane + quartiles par espèce
# (médiane = plus robuste que la moyenne face aux valeurs extrêmes)
iris %>%
  group_by(Species) %>%
  summarise(
    Petale_Long_med = median(Petal.Length),
    Petale_Long_Q1  = quantile(Petal.Length, 0.25),
    Petale_Long_Q3  = quantile(Petal.Length, 0.75)
  )

# INTERPRÉTATION (quartiles) :
#    Les intervalles [Q1-Q3] de Petal.Length ne se chevauchent pas entre
#    espèces -> la longueur de pétale suffit presque seule à identifier
#    l'espèce. Médiane ~ moyenne -> distributions symétriques, sans outlier.

# 3. Matrice de corrélation entre les 4 mesures
# cor() mesure si deux variables "bougent ensemble" (entre -1 et +1).
# On ne garde que les colonnes numériques (les 4 premières).
matrice_cor <- cor(iris[, 1:4])
round(matrice_cor, 2)   # arrondi à 2 décimales pour lire facilement

# INTERPRÉTATION (corrélation) :
#    Corrélation max : Petal.Length / Petal.Width (0,96) = variables quasi
#    redondantes. Sepal.Length aussi liée aux pétales (0,87 ; 0,82).
#    Sepal.Width se comporte à part : corrélations faibles/négatives.
#    Paire la plus indépendante : Sepal.Length / Sepal.Width (-0,12).