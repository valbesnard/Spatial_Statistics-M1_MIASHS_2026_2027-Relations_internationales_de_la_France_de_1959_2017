# Réalisation du df contenant le nombre de visites par pays et par période
nb_visite_asie <- deplacements_sf %>%
  mutate(
    periode = if_else(
      annee_du_voyage < 1991,
      "De 1959 à 1990",
      "De 1991 à 2017"
    )
  ) %>%
  group_by(periode, pays, code_pays) %>%
  summarise(
    nombre_de_visite = n(),
    geometry = first(geometry),
    .groups = "drop"
  ) %>%
  mutate(
    iso_a2 = countrycode(
      code_pays,
      "iso3c",
      "iso2c",
      custom_match = c(
        "CDN" = "CA",
        "RCH" = "CL",
        "CSK" = "NA",
        "YUG" = "NA",
        "XKX" = "XK"
      )
    )
  )

# Récupération des pays asiatiques
asie <- monde %>%
  filter(continent == "Asia")

# Filtrage des pays asiatiques
nb_visite_asie <- nb_visite_asie %>%
  filter(iso_a2 %in% asie$iso_a2)

# Création du fond de carte pour les deux périodes
carte_asie <- bind_rows(
  asie %>% mutate(periode = "De 1959 à 1990"),
  asie %>% mutate(periode = "De 1991 à 2017")
) %>%
  left_join(
    nb_visite_asie %>%
      st_drop_geometry() %>%
      select(periode, iso_a2, nombre_de_visite),
    by = c("periode", "iso_a2")
  ) %>%
  mutate(
    periode = factor(
      periode,
      levels = c("De 1959 à 1990", "De 1991 à 2017")
    ),
    nombre_de_visite = tidyr::replace_na(nombre_de_visite, 0),
    categorie = case_when(
      nombre_de_visite == 0 ~ "0",
      nombre_de_visite == 1 ~ "1",
      nombre_de_visite <= 5 ~ "2 - 5",
      nombre_de_visite <= 10 ~ "6 - 10",
      nombre_de_visite <= 15 ~ "11 - 15",
      TRUE ~ "> 15"
    )
  )

# Réalisation des deux cartes
print(
  ggplot(carte_asie) +
    geom_sf(
      aes(fill = categorie),
      colour = "white"
    ) +
    facet_wrap(~periode) +
    scale_fill_manual(
      name = "Nombre de visites",
      values = c(
        "0"       = "#D9D9D9",
        "1"       = "#F29A9A",
        "2 - 5"   = "#D16262",
        "6 - 10"  = "#B53737",
        "11 - 15" = "#7A1B1B",
        "> 15"    = "#400000"
      ),
      breaks = c("0", "1", "2 - 5", "6 - 10", "11 - 15", "> 15"),
      drop = FALSE
    ) +
    theme_void() +
    labs(
      title = "Nombre de visites en Asie selon la période"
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