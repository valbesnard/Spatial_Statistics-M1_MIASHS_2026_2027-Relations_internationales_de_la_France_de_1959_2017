# Spatial Statistics – Relations internationales de la France de 1959 à 2017

## Présentation

Ce projet de M1 MIASHS, réalisé dans le cadre du cours de *Spatial Statistics*, propose une analyse des données relatives aux déplacements des présidents de la République et des Premiers ministres français sur la période 1959-2017, afin d'étudier les relations internationales de la France.

Pour la réalisation de ce projet, le jeu de données suivant a été utilisé : [Déplacements des présidents de la République et des premiers ministres depuis 1945](https://www.data.gouv.fr/datasets/deplacements-des-presidents-de-la-republique-et-des-premiers-ministres-depuis-1945).

Le projet a été réalisé par Valentin BESNARD et Alec DE BONET D’OLEON.

## Organisation du projet

`main.qmd` : Fichier principal.

`codes.d` : Répertoire des codes R pour l'importation des packages, la préparation des données et la génération des graphiques

`datas.d` : Répertoire contenant le jeu de données, la version originale et une copie nettoyée des doublons.

`rendus.d` : Répertoire contenant les fichiers PDF et HTML généré par RStudio.

`styles.d` : Répertoire contenant les fichiers pour le formatage des fichiers PDF et HTML.

`references.bib` : Fichier servant à la génération de la bibliographie.

## Pré-requis à la récupération du projet

### Git

- [Installation pour Windows](https://git-scm.com/install/windows)
- [Installation pour Linux](https://git-scm.com/install/linux)

## Pré-requis à l'exécution du projet

### R

Miroirs officiels de téléchargement de R en France :

- [https://pbil.univ-lyon1.fr/CRAN/](https://pbil.univ-lyon1.fr/CRAN/)
- [https://mirror.ibcp.fr/pub/CRAN/](https://mirror.ibcp.fr/pub/CRAN/)
- [https://cran.asnr.fr/](https://cran.asnr.fr/)

Liste complète des miroirs :

- [https://cran.r-project.org/mirrors.html](https://cran.r-project.org/mirrors.html)

### Packages R

Pour installer l'ensemble des packages nécessaires, exécuter la commande suivante dans la console de RStudio :

```r
install.packages(c(
  "sf",
  "tidyverse",
  "terra",
  "spData",
  "dplyr",
  "ggplot2",
  "ggrepel",
  "countrycode"
))
```

### LaTeX

[Tinytex](https://github.com/rstudio/tinytex-releases) est suffisant.

## Récupération du projet

Dans un terminal, se placer dans le dossier dans lequel le projet doit être téléchargé, puis exécuter la commande suivante :

```sh
git clone https://github.com/valbesnard/Spatial_Statistics-M1_MIASHS_2026_2027-Relations_internationales_de_la_France_de_1959_2017.git
```

## Rendu du projet

Les rendus générés sont disponibles dans le dossier `rendus.d`.

Pour générer les rendus, ouvrir le fichier `main.qmd` dans RStudio, puis cliquer sur **Render**.