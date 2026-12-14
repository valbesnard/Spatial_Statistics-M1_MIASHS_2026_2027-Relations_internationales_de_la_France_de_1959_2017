# ====== Carte Océanie : avant et après 1991 ======

# Pays hors d'Océanie visibles sur la carte : ils restent en gris, comme "0 visite"
pays_exclus <- c(
  # Asie du Sud-Est
  "Indonésie", "Malaisie", "Singapour", "Philippines", "Thaïlande"
)

# 1. Nombre de visites par pays et par période + catégories
visites_par_periode <- deplacements_sf %>%
  filter(!pays %in% pays_exclus) %>%
  mutate(periode = if_else(annee_du_voyage < 1991, "De 1957 à 1990", "De 1991 à 2017"),
         periode = factor(periode, levels = c("De 1957 à 1990", "De 1991 à 2017"))) %>%
  group_by(periode, pays, code_pays) %>%
  summarise(nombre_de_visite = n(),
            geometry = first(geometry),
            .groups = "drop") %>%
  mutate(categorie = cut(nombre_de_visite,
                         breaks = c(0, 1, 2, 5, 10, Inf),
                         labels = c("1", "2", "3 - 5", "6 - 10", "> 10")),
         categorie = as.character(categorie)) %>%
  arrange(nombre_de_visite)

# 2. Décalage des longitudes (0–360°) pour ne pas couper le Pacifique
monde_pacifique <- monde %>%
  sf::st_transform(4326) %>%
  sf::st_shift_longitude()

visites_pacifique <- visites_par_periode %>%
  sf::st_as_sf() %>%
  sf::st_transform(4326) %>%
  sf::st_shift_longitude()

# 3. Carte : les deux périodes côte à côte
print(ggplot() +
        # Fond : tous les pays en "0 visite" (apparaît dans les deux panneaux)
        geom_sf(
          data = monde_pacifique,
          aes(fill = "0"),
          colour = "white"
        ) +
        # Pays visités, colorés selon leur catégorie
        geom_sf(
          data = visites_pacifique,
          aes(fill = categorie),
          colour = "white"
        ) +
        facet_wrap(~ periode) +
        scale_fill_manual(
          name = "Nombre de\nvisites",
          values = c(
            "0"      = "#D9D9D9",
            "1"      = "#F29A9A",
            "2"      = "#D16262",
            "3 - 5"  = "#B53737",
            "6 - 10" = "#7A1B1B",
            "> 10"   = "#400000"
          ),
          breaks = c("0", "1", "2", "3 - 5", "6 - 10", "> 10"),
          drop = FALSE
        ) +
        coord_sf(
          xlim = c(78, 190),    # 134° ± 56° : l'Australie au centre, jusqu'aux Samoa
          ylim = c(-55, 5),     # -25° ± 30°
          expand = FALSE
        ) +
        theme_void() +
        labs(
          title = "Nombre de visites en Océanie selon la période"
        ) +
        theme(
          plot.title = element_text(
            size = 16,
            face = "bold",
            hjust = 0.5
          ),
          strip.text = element_text(
            size = 14,
            face = "bold"
          ),
          legend.text = element_text(size = 11),
          legend.title = element_text(size = 12)
        )
)