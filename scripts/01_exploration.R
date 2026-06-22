# Botanica Iris — Étape 1 : Exploration et préparation

# 1. Chargement des données 
data(iris)              

# 2. Premier aperçu 
head(iris)              # 6 premières lignes
dim(iris)               # dimensions : lignes x colonnes

# 3. Structure et types de variables 
str(iris)               # type de chaque colonne + aperçu

# 4. Résumé statistique rapide 
summary(iris)           # min, max, quartiles, moyenne + comptage des espèces

# 5. Détection des valeurs manquantes 
sum(is.na(iris))        # nombre total de valeurs manquantes (NA)
colSums(is.na(iris))    # NA par colonne

# 6. Équilibre des classes 
table(iris$Species)     # combien de fleurs par espèce 

# >> INTERPRÉTATION : 150 obs. équilibrées (50/espèce), 0 valeur manquante.
#    4 variables quantitatives + 1 qualitative (Species, un Factor).
#    Les pétales varient bien plus que les sépales -> piste de séparation des espèces.