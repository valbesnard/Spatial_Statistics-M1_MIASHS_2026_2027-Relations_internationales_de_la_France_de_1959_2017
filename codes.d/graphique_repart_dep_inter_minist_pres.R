repartition <- deplacements_etranger %>%
  group_by(fonction) %>%
  summarise(
    nb_deplacements = n(),
    .groups = "drop"
  ) %>%
  mutate(
    proportion = nb_deplacements / sum(nb_deplacements)
  )

print(
  ggplot(
    repartition,
    aes(x = "Déplacements internationaux", y = proportion, fill = fonction)
  ) +
    geom_col(width = 0.6) +
    geom_text(
      aes(label = scales::percent(proportion, accuracy = 0.01)),
      position = position_stack(vjust = 0.5),
      color = "white",
      size = 5
    ) +
    scale_y_continuous(
      labels = scales::percent,
      expand = c(0, 0)
    ) +
    scale_fill_manual(
      values = c(
        "Président de la République" = "#0077C7",
        "Premier ministre" = "#c75200"
      )
    ) +
    labs(
      title = "Répartition des déplacements internationaux entre fonctions",
      x = NULL,
      y = "Part des déplacements",
      fill = "Fonction"
    ) +
    theme_minimal() +
    theme(
      text = element_text(size = 15),
      plot.title = element_text(size = 20, face = "bold")
    )
)