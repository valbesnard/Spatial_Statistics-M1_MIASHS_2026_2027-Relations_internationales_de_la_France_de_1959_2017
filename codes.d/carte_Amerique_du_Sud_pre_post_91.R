# ====== Carte Amérique du Sud : avant et après 1991 ======

# Pays hors d'Amérique du Sud visibles sur la carte : ils restent en gris, comme "0 visite"
pays_exclus <- c(
  # Amérique centrale
  "Mexique", "Guatemala", "Belize", "Honduras", "Salvador", "Nicaragua",
  "Costa Rica", "Panama",
  # Caraïbes
  "Cuba", "Jamaïque", "Haïti", "République dominicaine",
  "Trinité-et-Tobago", "Barbade", "Grenade", "Sainte-Lucie",
  "Saint-Vincent-et-les-Grenadines", "Dominique", "Antigua-et-Barbuda",
  "Saint-Christophe-et-Niévès"
)

# 1. Nombre de visites par pays et par période + catégories
visites_par_periode <- deplacements_sf %>%
  filter(!pays %in% pays_exclus) %>%
  mutate(periode = if_else(annee_du_voyage < 1991, "De 1959 à 1990", "De 1991 à 2017"),
         periode = factor(periode, levels = c("De 1959 à 1990", "De 1991 à 2017"))) %>%
  group_by(periode, pays, code_pays) %>%
  summarise(nombre_de_visite = n(),
            geometry = first(geometry),
            .groups = "drop") %>%
  mutate(categorie = cut(nombre_de_visite,
                         breaks = c(0, 1, 2, 5, 10, Inf),
                         labels = c("1", "2", "3 - 5", "6 - 10", "> 10")),
         categorie = as.character(categorie)) %>%
  arrange(nombre_de_visite)

# 2. Carte : les deux périodes côte à côte
print(ggplot() +
        # Fond : tous les pays en "0 visite" (apparaît dans les deux panneaux)
        geom_sf(
          data = monde,
          aes(fill = "0"),
          colour = "white"
        ) +
        # Pays visités, colorés selon leur catégorie
        geom_sf(
          data = visites_par_periode,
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
          xlim = c(-92, -30),   # des Galápagos à la pointe du Brésil
          ylim = c(-57, 14),    # du cap Horn au nord du Venezuela
          default_crs = sf::st_crs(4326),
          expand = FALSE
        ) +
        theme_void() +
        labs(
          title = "Nombre de visites en Amérique du Sud selon la période"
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