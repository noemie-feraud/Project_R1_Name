# Botanica Iris — Étape 3 : Distributions (histogrammes + boxplots)

library(ggplot2)
library(dplyr)
library(tidyr)
data(iris)

# CHARTE COULEUR (réutilisée sur TOUS les graphes du projet) 
# Palette Okabe-Ito : élégante ET lisible par les daltoniens (détail pro).
palette_iris <- c(setosa     = "#E69F00",   # orange
                  versicolor = "#56B4E9",   # bleu ciel
                  virginica  = "#009E73")   # vert

# Passage en format long : 4 colonnes -> 2 colonnes (Mesure, Valeur) 
iris_long <- iris %>%
  pivot_longer(cols = -Species, names_to = "Mesure", values_to = "Valeur")

# Graphe 1 — Histogrammes (répartition des valeurs)

p_hist <- ggplot(iris_long, aes(x = Valeur, fill = Species)) +
  geom_histogram(position = "identity", alpha = 0.6, bins = 20, color = "white") +
  facet_wrap(~Mesure, scales = "free") +
  scale_fill_manual(values = palette_iris) +
  labs(title = "Distribution des mesures par espèce",
       subtitle = "Les pétales isolent nettement setosa ; les sépales se chevauchent",
       x = "Valeur (cm)", y = "Effectif", fill = "Espèce") +
  theme_minimal(base_size = 12) +
  theme(plot.title = element_text(face = "bold"))

print(p_hist)
ggsave("figures/histogrammes.png", p_hist, width = 9, height = 6, dpi = 300)

# INTERPRÉTATION (histogrammes) :
#    Pétales : la distribution est BIMODALE -> pic setosa isolé tout à gauche,
#    suivi d'un TROU vide (aucune fleur entre ~2 et 3 cm sur Petal.Length),
#    puis versicolor/virginica qui se recouvrent légèrement.
#    Sépales : forte superposition des 3 espèces -> faible pouvoir de séparation.
#    Détail cohérent : setosa décalée vers la droite sur Sepal.Width
#    (sépales les plus larges, comme vu dans les stats descriptives). 

# Graphe 2 — Boxplots (détection des outliers)

p_box <- ggplot(iris_long, aes(x = Species, y = Valeur, fill = Species)) +
  geom_boxplot(outlier.color = "red", outlier.size = 2) +
  facet_wrap(~Mesure, scales = "free_y") +
  scale_fill_manual(values = palette_iris) +
  labs(title = "Distribution et valeurs aberrantes par espèce",
       subtitle = "Points rouges = outliers (au-delà de 1,5 × l'écart interquartile)",
       x = NULL, y = "Valeur (cm)") +
  theme_minimal(base_size = 12) +
  theme(legend.position = "none", plot.title = element_text(face = "bold"))

print(p_box)
ggsave("figures/boxplots.png", p_box, width = 9, height = 6, dpi = 300)

# INTERPRÉTATION (boxplots) :
#    Pétales : les 3 boîtes ne se chevauchent pas -> séparation nette des espèces.
#    Sépales : fort chevauchement (surtout versicolor/virginica) -> peu discriminants.
#    Outliers : ~9 points rouges sur 150, proches des boîtes -> fleurs atypiques
#    mais plausibles (pas des erreurs) -> on les CONSERVE.

# Boxplot ZOOM : Petal.Length seul (version pour la prés, lisible)

p_box_petal <- ggplot(iris, aes(x = Species, y = Petal.Length, fill = Species)) +
  geom_boxplot(outlier.color = "red", outlier.size = 2) +
  scale_fill_manual(values = palette_iris) +
  labs(title = "Longueur des pétales : 3 espèces, 3 niveaux distincts",
       subtitle = "Les boîtes ne se chevauchent pas : le pétale identifie l'espèce",
       x = NULL, y = "Longueur du pétale (cm)") +
  theme_minimal(base_size = 13) +
  theme(legend.position = "none", plot.title = element_text(face = "bold"))

print(p_box_petal)
ggsave("figures/boxplot_petal_zoom.png", p_box_petal, width = 7, height = 5, dpi = 300)