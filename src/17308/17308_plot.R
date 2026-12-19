# Packages -------------------

library(here)
library(ggplot2)
library(tidyr)
library(scales)
library(dplyr)

# Functions ------------------

source(here("src", "Utils", "Format_Theme.R"))
source(here("src", "Utils", "Format_Tausendertrennzeichen.R"))
source(here("src", "Utils", "Format_Achsenbeschriftung.R"))
source(here("src", "Utils", "Export_Plot.R"))
source(here("src", "Utils", "Write_InfoPage.R"))

# Read Data ------------------

source(here("src", "17308", "17308_clean.R"))

# Transform Data -------------

data17308_pest <- data17308 %>%
  filter(Pestjahr == TRUE) %>%
  select(Jahr, Bevölkerungszahl)

# Manipulation:
# zusätzlich 1500 mit Werten von 1501 für bessere x-Achsen-Darstellung
additional_entry <- tibble(
  Jahr = 1500,
  Bevölkerungszahl = 9500,
  Pestjahr = FALSE
)

data17308 <- data17308 %>%
  bind_rows(additional_entry) %>%
  # Jahre anpassen für bessere x-Achsen-Darstellung
  mutate(
    Jahr = case_when(
      Jahr == 1699 ~ 1700,
      Jahr == 1501 ~ 1502,
      TRUE ~ Jahr
    )
  )

# Pestdaten ebenfalls anpassen
data17308_pest <- data17308_pest %>%
  mutate(
    Jahr = if_else(Jahr == 1501, 1502, Jahr)
  )

# Plot -----------------------

plot17308 <- ggplot(data = data17308, aes(x = Jahr)) +
  geom_segment(
    data = data17308_pest,
    aes(
      x = Jahr, y = max(Bevölkerungszahl),
      xend = Jahr, yend = Bevölkerungszahl + 120,
      color = "Pestjahr"
    ),
    linewidth = 0.8,
    lineend = "round",
    key_glyph = "path"
  ) +
  geom_text(
    data = data17308_pest,
    aes(
      x = Jahr, y = max(Bevölkerungszahl + 900),
      label = c(1501, 1517, 1525, 1540, 1552, 1563, 1577, 1582, 1593, 1609, 1627, 1634, 1666)
    ),
    color = "black", size = 2.14, # ggplot geom_text<>size ratio: x/(14/5) => 6.5/(14/5) = 2.14
    angle = 90,
  ) +
  geom_area(aes(y = Bevölkerungszahl, fill = "Bevölkerungszahl"), show.legend = TRUE) +
  scale_x_continuous(
    limits = c(1500, 1700),
    breaks = c(1500, 1550, 1600, 1650, 1700),
    guide = guide_axis(angle = 45),
    expand = expansion(mult = c(0, 0))
  ) +
  scale_y_continuous(
    limits = c(0, 15000),
    breaks = breaks_pretty(),
    expand = expansion(mult = c(0, 0)),
    labels = ch_numbers
  ) +
  scale_color_manual(
    values = c("Pestjahr" = "#F7CB45"),
    labels = c("Pestjahr"),
    breaks = c("Pestjahr"),
  ) +
  scale_fill_manual(
    values = c("Bevölkerungszahl" = "#7BAFDE"),
    labels = c("Anzahl Einwohner"),
    breaks = c("Bevölkerungszahl")
  ) +
  guides(
    fill = guide_legend(order = 1),
    color = guide_legend(
      order = 2,
      override.aes = list(fill = NA)
    )
  ) +
  coord_cartesian(clip = "off") +
  theme_sgb_basis() +
  theme(
    axis.text.y = element_text(
      margin = margin(r = 5),
      hjust = 1
    ),
    plot.margin = margin(0.5, 0.9, 0, 0, "lines"),
    legend.position = "none",
    legend.key.height = unit(2.05, "mm"), # entspricht 1.64mm
    legend.key.width = unit(5, "mm"), # entspricht 4mm
    legend.box = "vertical",
    legend.box.just = "left",
    legend.spacing.y = unit(0.2, "cm"),
    legend.margin = margin(0, 0, 0, 0, "cm"),
  )

# Write Info Page ------------

write_info_page(
  plot_obj = plot17308,
  plot_id = 17308,
  volume = 4,
  csv_suffix = 3,
  ark_parent_suffix = "Q9BWyP6ySiOnG_U8ZZaKugO"

)

# Export ---------------------

export_plot(plot17308, 4, 114.5, 63.8, 28, 8,
  plot_suffix = 1,
  legend_suffix = 2,
  ark_parent_suffix = "Q9BWyP6ySiOnG_U8ZZaKugO"
)
