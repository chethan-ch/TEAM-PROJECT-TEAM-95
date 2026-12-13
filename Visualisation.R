# Run Analysis.R first to prepare clean data and tab.
plot <- ggplot(clean, aes(Treatment, fill=Survival)) +
  geom_bar(position='fill', width=.65) +
  scale_y_continuous(labels=function(x) paste0(100*x,'%'), expand=expansion(mult=c(0,.05))) +
  labs(title='Horse survival by surgical treatment', x='Treatment group', y='Proportion of horses (%)', fill='Outcome') +
  theme_minimal(base_size=13)
print(plot)
ggsave('Horse_Survival_Plot.png', plot, width=8, height=5, dpi=300)
write.csv(as.data.frame.matrix(tab), 'Contingency_Table.csv')
