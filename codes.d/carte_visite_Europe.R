# 1. Nombre de visites par pays et par période
pays_exclus <- c("France","Maroc", "Algérie", "Tunisie", "Egypte", "Libye", "Syrie", "Irak", "Iran", "Arménie")

visites_par_periode_europe <- deplacements_sf %>% 
  filter(!pays %in% pays_exclus) %>% 
  mutate(periode = if_else(annee_du_voyage < 1991, "1959-1990", "1991-2017"),
         periode = factor(periode, levels = c("1959-1990", "1991-2017"))) %>% 
  group_by(periode, pays, code_pays) %>% 
  summarise(nombre_de_visite = n(),
            geometry = first(geometry),
            .groups = "drop") %>% 
  mutate(categorie = cut(nombre_de_visite,
                         breaks = c(0, 1, 2, 5, 10, Inf),
                         labels = c("1", "2", "3 - 5", "6 - 10", "> 10")),
         categorie = as.character(categorie)) %>% 
  arrange(nombre_de_visite)

visites_par_periode_europe %>% 
  filter(pays == "Andorre") 

# 2. Carte : les deux périodes côte à côte, centrées sur l'Europe
print(ggplot() +
        # Fond : tous les pays en "0 visite" (apparaît dans les deux panneaux)
        geom_sf(
          data = monde,
          aes(fill = "0"),
          colour = "white"
        ) +
        # Pays visités, colorés selon leur catégorie
        geom_sf(
          data = visites_par_periode_europe,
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
          xlim = c(-25, 45),    # de l'Islande à l'ouest de la Russie
          ylim = c(34, 72),     # de la Crète au nord de la Scandinavie
          default_crs = sf::st_crs(4326),
          expand = FALSE
        ) +
        theme_void() +
        labs(
          title = "Nombre de visites en Europe selon la période"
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