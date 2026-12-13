
library(tidyverse)

# Load dataset
horse <- read_csv("horse.csv", show_col_types = FALSE)

# Data cleaning
clean <- horse %>%
  filter(
    surgery %in% c("yes", "no"),
    outcome %in% c("lived", "died", "euthanized")
  ) %>%
  mutate(
    Treatment = factor(
      if_else(surgery == "yes", "Surgery", "No surgery"),
      levels = c("Surgery", "No surgery")
    ),
    Survival = factor(
      if_else(outcome == "lived", "Survived", "Did not survive"),
      levels = c("Survived", "Did not survive")
    )
  )

# Create contingency table
tab <- table(clean$Treatment, clean$Survival)

print(addmargins(tab))

# Calculate percentages
plot_data <- clean %>%
  count(Treatment, Survival) %>%
  group_by(Treatment) %>%
  mutate(Percentage = n / sum(n) * 100) %>%
  ungroup()

# Create improved visualisation
survival_plot <- ggplot(
  plot_data,
  aes(x = Treatment, y = Percentage, fill = Survival)
) +
  geom_col(width = 0.6) +
  geom_text(
    aes(label = sprintf("%.2f%%", Percentage)),
    position = position_stack(vjust = 0.5),
    colour = "white",
    fontface = "bold",
    size = 5
  ) +
  scale_fill_manual(
    values = c(
      "Survived" = "#2E8B57",
      "Did not survive" = "#D9534F"
    )
  ) +
  scale_y_continuous(
    breaks = seq(0, 100, 25),
    labels = function(x) paste0(x, "%")
  ) +
  labs(
    title = "Horse Survival by Surgical Treatment",
    subtitle = "Comparison of survival proportions",
    x = "Treatment Group",
    y = "Proportion of Horses (%)",
    fill = "Survival Outcome",
    caption = paste("Total horses:", nrow(clean))
  ) +
  theme_minimal(base_size = 13) +
  theme(legend.position = "bottom")

# Display graph
print(survival_plot)

# Save graph
ggsave(
  "Horse_Survival_Plot.png",
  plot = survival_plot,
  width = 9,
  height = 6,
  dpi = 300
)

# Save contingency table with totals
write.csv(
  as.matrix(addmargins(tab)),
  "Contingency_Table.csv"
)

print("Visualisation completed successfully")

