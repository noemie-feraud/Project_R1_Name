# Botanica Iris — Étape 3 (climax) : Scatter plot révélation


library(ggplot2)
data(iris)

# Charte couleur (rappelée pour que le script soit autonome)
palette_iris <- c(setosa     = "#E69F00",
                  versicolor = "#56B4E9",
                  virginica  = "#009E73")

# LE graphe : Petal.Length x Petal.Width, coloré par espèce

p_scatter <- ggplot(iris, aes(x = Petal.Length, y = Petal.Width, color = Species)) +
  geom_point(size = 2.5, alpha = 0.8) +                    # chaque point = 1 fleur
  scale_color_manual(values = palette_iris) +
  labs(
    title = "Deux mesures suffisent à identifier l'espèce",
    subtitle = "Longueur x largeur des pétales : 3 nuages nettement séparés",
    x = "Longueur du pétale (cm)",
    y = "Largeur du pétale (cm)",
    color = "Espèce"
  ) +
  theme_minimal(base_size = 13) +
  theme(
    plot.title = element_text(face = "bold"),
    legend.position = "bottom"
  )

print(p_scatter)
ggsave("figures/scatter_petales.png", p_scatter, width = 8, height = 6, dpi = 300)

# INTERPRÉTATION (scatter) :
#    3 nuages distincts. setosa totalement isolée en bas à gauche (vide net).
#    versicolor et virginica forment une diagonale (reflet de la corrélation
#    0,96 longueur/largeur de pétale) et ne se touchent qu'à leur frontière.
#    -> Les pétales permettent une classification quasi parfaite des espèces.


# règle de décision (ligne verticale setosa)

p_scatter_rule <- p_scatter +
  geom_vline(xintercept = 2.5, linetype = "dashed",
             color = "grey40", linewidth = 0.8) +
  annotate("text", x = 2.5, y = 2.3, hjust = -0.05,
           label = "Petal.Length < 2,5  =>  setosa (0 erreur)",
           size = 4, fontface = "italic", color = "grey20")

print(p_scatter_rule)
ggsave("figures/scatter_regle.png", p_scatter_rule, width = 8, height = 6, dpi = 300)

# INTERPRÉTATION (règle) :
#    La ligne à 2,5 cm sépare PARFAITEMENT setosa du reste -> une règle
#    ultra-simple classe 1/3 du dataset sans aucune erreur.