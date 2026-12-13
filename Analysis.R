library(tidyverse)
horse <- read_csv('horse.csv', show_col_types = FALSE)
print(dim(horse))
clean <- horse %>% filter(surgery %in% c('yes','no'), outcome %in% c('lived','died','euthanized')) %>% mutate(Treatment = factor(if_else(surgery == 'yes','Surgery','No surgery'), levels=c('Surgery','No surgery')), Survival = factor(if_else(outcome == 'lived','Survived','Did not survive'), levels=c('Survived','Did not survive')))
print(table(clean$Treatment, clean$outcome))
tab <- table(clean$Treatment, clean$Survival)
print(tab)
print(prop.table(tab, 1))
print(outer(rowSums(tab), colSums(tab))/sum(tab))
print(prop.test(tab[, 'Survived'], rowSums(tab), correct=TRUE))

  clean,
  aes(x = Treatment, fill = Survival)
) +
  geom_bar(position = "fill") +
  scale_y_continuous(
    labels = function(x) paste0(x * 100, "%")
  ) +
  scale_fill_manual(
    values = c(
      "Survived" = "#2E8B57",
      "Did not survive" = "#D9534F"
    )
  ) +
  labs(
    title = "Horse Survival by Surgical Treatment",
    x = "Treatment Group",
    y = "Proportion of Horses (%)",
    fill = "Survival Outcome"
  ) +
  theme_minimal()

# Display graph
print(survival_plot)

# Save graph
ggsave(
  "Horse_Survival_Plot.png",
  plot = survival_plot,
  width = 8,
  height = 5,
  dpi = 300
)

# Save contingency table
write.csv(
  as.matrix(tab),
  "Contingency_Table.csv"
)
