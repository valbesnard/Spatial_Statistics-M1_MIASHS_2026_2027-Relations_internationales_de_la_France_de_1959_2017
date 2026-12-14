top_8_pm <- deplacements_etranger %>%
  filter(fonction == "Premier ministre") %>%
  group_by(pays) %>%
  summarise(
    nb_visites = n(),
    .groups = "drop"
  ) %>%
  mutate(
    proportion = nb_visites / sum(nb_visites)
  ) %>%
  slice_max(nb_visites, n = 5) %>%
  arrange(proportion)

print(
  ggplot(
    top_8_pm,
    aes(x = proportion, y = reorder(pays, proportion))
  ) +
    geom_col(
      fill = "#c75200",
      width = 0.7
    ) +
    geom_text(
      aes(label = scales::percent(proportion, accuracy = 0.1)),
      hjust = -0.15,
      size = 4.5
    ) +
    scale_x_continuous(
      labels = scales::percent,
      expand = expansion(mult = c(0, 0.15))
    ) +
    labs(
      title = "Principales destinations internationales des Premiers ministres",
      x = "Part des déplacements internationaux",
      y = "Pays"
    ) +
    theme_minimal() +
    theme(
      text = element_text(size = 15),
      plot.title = element_text(size = 20, face = "bold"),
      axis.title = element_text(size = 15),
      axis.text = element_text(size = 13)
    )
)