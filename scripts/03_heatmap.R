# Botanica Iris — Heatmap de corrélation (fin Étape 2)

library(ggplot2)
data(iris)

# 1. Calcul de la matrice de corrélation
matrice_cor <- cor(iris[, 1:4])

# 2. Passage au format "long" pour ggplot
# ggplot a besoin d'une ligne par case : (variable1, variable2, valeur).
# as.table + as.data.frame fait ça en base R, sans package supplémentaire.
cor_long <- as.data.frame(as.table(matrice_cor))
# -> colonnes automatiques : Var1, Var2, Freq (= la corrélation)

# 3. Construction du heatmap 
p_heatmap <- ggplot(cor_long, aes(x = Var1, y = Var2, fill = Freq)) +
  geom_tile(color = "white", linewidth = 1) +              # les cases
  geom_text(aes(label = round(Freq, 2)), size = 4) +       # la valeur dans chaque case
  scale_fill_gradient2(                                    # échelle de couleur divergente
    low = "#3B4CC0", mid = "white", high = "#B40426",
    midpoint = 0, limits = c(-1, 1),
    name = "Corrélation"
  ) +
  labs(
    title = "Corrélation entre les mesures des fleurs d'Iris",
    subtitle = "Les pétales sont fortement liés ; Sepal.Width se comporte à part",
    x = NULL, y = NULL
  ) +
  theme_minimal(base_size = 12) +
  theme(
    axis.text.x = element_text(angle = 45, hjust = 1),     # noms en x inclinés
    panel.grid  = element_blank(),
    plot.title  = element_text(face = "bold")
  )

print(p_heatmap)

# 4. Export du graphique dans le dossier figures/ 
ggsave("figures/heatmap_correlation.png", p_heatmap,
       width = 7, height = 6, dpi = 300)

# >> INTERPRÉTATION : corrélation max Petal.Length/Petal.Width (0,96, rouge vif).
#    Sepal.Width ressort en bleu (corrélations faibles/négatives) -> variable à part.