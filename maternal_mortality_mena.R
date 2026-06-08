# ==========================================
# Maternal Mortality Trends in MENA Countries
# (2000–2023)
#
# Author: Parisa Ayoubi, MPH
#
# Purpose:
# To compare maternal mortality trends between
# conflict-affected and non-conflict countries
# in the Middle East and North Africa from
# 2000–2023.
#
# Data source: 
# Our World in Data Maternal Mortality Ratio
# (sourced from WHO Global Health Observatory)
# ==========================================

library(tidyverse)

# ------------------------------------------
# step 1: import data
# ------------------------------------------

mmr <- read.csv(
  "~/Desktop/maternal-mortality-ratio-who-gho.csv"
)

# ------------------------------------------
# step 2: select countries of interest
# ------------------------------------------

conflict_countries <- c(
  "Yemen",
  "Syria",
  "Iraq",
  "Libya"
)

comparison_countries <- c(
  "Jordan",
  "Lebanon",
  "Tunisia",
  "Morocco",
  "Saudi Arabia",
  "United Arab Emirates",
  "Qatar",
  "Kuwait",
  "Oman",
  "Egypt",
  "Iran"
)

all_countries <- c(
  conflict_countries,
  comparison_countries
)

# ------------------------------------------
# step 3: filter for years and countries
# ------------------------------------------

mmr_subset <- mmr %>%
  filter(
    Entity %in% all_countries,
    Year >= 2000,
    Year <= 2023
  )

# ------------------------------------------
# step 4: create a conflict status variable
# ------------------------------------------

mmr_subset <- mmr_subset %>%
  mutate(
    group = case_when(
      Entity %in% conflict_countries ~ "Conflict-Affected",
      TRUE ~ "Comparison Countries"
    )
  )

# ------------------------------------------
# step 5: calculate annual averages
# ------------------------------------------

trend_data <- mmr_subset %>%
  group_by(group, Year) %>%
  summarize(
    mean_mmr = mean(
      Maternal.mortality.ratio..per.100.000.live.births.,
      na.rm = TRUE
    ),
    .groups = "drop"
  )

# ------------------------------------------
# step 6: create trend figure
# ------------------------------------------

ggplot(
  trend_data,
  aes(
    x = Year,
    y = mean_mmr,
    color = group
  )
) +
  geom_line(linewidth = 2) +
  geom_point(size = 2) +
  
  scale_color_manual(
    values = c(
      "Conflict-Affected" = "#7D5A7B",
      "Comparison Countries" = "#6D8AA6"
    )
  ) +
  
  scale_x_continuous(
    breaks = seq(2000, 2024, by = 4)
  ) +
  
  labs(
    title = "Maternal Mortality Trends in MENA Countries (2000–2023)",
    subtitle = "Conflict-affected countries (Syria, Yemen, Iraq, Libya) compared with selected non-conflict MENA countries",
    x = "Year",
    y = "Maternal mortality ratio\n(per 100,000 live births)",
    color = NULL,
    caption = "Source: Our World in Data, 2000–2023"
  ) +
  
  theme_minimal(base_size = 14) +
  
  theme(
    aspect.ratio = 0.6,
    
    plot.title = element_text(
      face = "bold",
      size = 22,
      hjust = 0.5
    ),
    
    plot.subtitle = element_text(
      size = 12,
      hjust = 0.5
    ),
    
    axis.title.x = element_text(
      margin = margin(t = 25)
    ),
    
    axis.title.y = element_text(
      margin = margin(r = 15)
    ),
    
    plot.caption = element_text(
      size = 7,
      color = "gray60",
      hjust = 1
    ),
    
    legend.position = "top",
    
    panel.grid.minor = element_blank(),
    
    panel.background = element_rect(
      fill = "white",
      color = NA
    ),
    
    plot.background = element_rect(
      fill = "white",
      color = NA
    ),
    
    plot.margin = margin(
      t = 25,
      r = 40,
      b = 25,
      l = 40
    )
  )

# ------------------------------------------
# step 7: save figure
# ------------------------------------------

ggsave(
  "~/Desktop/GitHub Projects/maternal_mortality_trends_mena_2000_2023.png",
  width = 14,
  height = 9,
  dpi = 300
)

# ------------------------------------------
# step 8: create country-level figure
# ------------------------------------------

featured_countries <- c(
  "Yemen",
  "Syria",
  "Iraq",
  "Libya",
  "Iran",
  "Jordan",
  "Lebanon"
)

featured_data <- mmr_subset %>%
  filter(
    Entity %in% featured_countries
  )

ggplot(
  featured_data,
  aes(
    x = Year,
    y = Maternal.mortality.ratio..per.100.000.live.births.,
    color = Entity
  )
) +
  geom_line(
    linewidth = 1.6
  ) +
  
  scale_color_manual(
    values = c(
      
      # Conflict countries (plum family)
      
      "Yemen" = "#5F4B66",
      "Syria" = "#7D5A7B",
      "Iraq" = "#9A7B9F",
      "Libya" = "#B89BB8",
      
      # Comparison countries (blue family)
      
      "Iran" = "#2E4F6F",
      "Jordan" = "#4F779B",
      "Lebanon" = "#7DAFD8"
    )
  ) +
  
  scale_x_continuous(
    breaks = seq(2000, 2024, by = 4)
  ) +
  
  labs(
    title = "Maternal Mortality Trends by Country (2000–2023)",
    subtitle = "Selected conflict-affected and comparison countries in the Middle East and North Africa",
    x = "Year",
    y = "Maternal mortality ratio\n(per 100,000 live births)",
    color = NULL,
    caption = "Source: Our World in Data, 2000–2023"
  ) +
  
  theme_minimal(base_size = 14) +
  
  theme(
    aspect.ratio = 0.6,
    
    plot.title = element_text(
      face = "bold",
      size = 22,
      hjust = 0.5
    ),
    
    plot.subtitle = element_text(
      size = 12,
      hjust = 0.5
    ),
    
    axis.title.x = element_text(
      margin = margin(t = 25)
    ),
    
    axis.title.y = element_text(
      margin = margin(r = 15)
    ),
    
    plot.caption = element_text(
      size = 7,
      color = "gray60",
      hjust = 1
    ),
    
    legend.position = "right",
    
    panel.grid.minor = element_blank(),
    
    panel.background = element_rect(
      fill = "white",
      color = NA
    ),
    
    plot.background = element_rect(
      fill = "white",
      color = NA
    ),
    
    plot.margin = margin(
      t = 25,
      r = 40,
      b = 25,
      l = 40
    )
  )

# ------------------------------------------
# step 9: save country-level figure
# ------------------------------------------

ggsave(
  "~/Desktop/GitHub Projects/maternal_mortality_by_country_2000_2023.png",
  width = 14,
  height = 9,
  dpi = 300
)
