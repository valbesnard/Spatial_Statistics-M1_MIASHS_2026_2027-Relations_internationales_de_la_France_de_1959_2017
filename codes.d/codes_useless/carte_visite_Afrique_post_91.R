# Réalisation du df contenant le nombre de visite par pays
nb_visite_par_pays_post_91 <- deplacements_sf %>% 
  filter(annee_du_voyage >= 1991) %>% 
  group_by(pays, code_pays) %>% 
  summarise(nombre_de_visite = n(),
            geometry = first(geometry),
            .groups = "drop") %>% 
  arrange(nombre_de_visite)

# Carte des pays visité une fois
print(ggplot() +
        geom_sf(
          data = monde,
          aes(fill = "0"),
          colour = "white") +
        geom_sf(
          data = filter(nb_visite_par_pays_post_91, nombre_de_visite == 1),
          aes(fill = "1"),
          colour = "white"
        ) +
        geom_sf(
          data = filter(nb_visite_par_pays_post_91, nombre_de_visite == 2),
          aes(fill = "2"),
          colour = "white"
        ) +
        geom_sf(
          data = filter(nb_visite_par_pays_post_91, nombre_de_visite == 3),
          aes(fill = "3"),
          colour = "white"
        ) +
        geom_sf(
          data = filter(nb_visite_par_pays_post_91, nombre_de_visite > 3),
          aes(fill = "> 3"),
          colour = "white"
        ) +
        scale_fill_manual(
          name = "Nombre de\nvisites",
          values = c(
            "0"   = "black",
            "1"   = "#3f007d",
            "2"   = "#6a51a3",
            "3"   = "#9e9ac8",  
            "> 3" = "#dadaeb"
          ),
          breaks = c("0","1", "2", "3", "> 3")
        ) +
        coord_sf(
          xlim = c(-20, 55),    # du Cap-Vert / Sénégal à la Somalie
          ylim = c(-36, 38),    # de l'Afrique du Sud à la Tunisie
          default_crs = sf::st_crs(4326),
          expand = FALSE
        )+
        theme_void() +
        labs(title = "Nombre de visites par pays (1991-2017)") +
        theme(
          plot.title = element_text(
            size = 16,
            face = "bold",
            hjust = 0.5
          )))
