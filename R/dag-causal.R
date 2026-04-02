# Simple DAG of core variables to print

# specify the DAG

dag_causal <- 
  dagify(
    Fit_o ~ PAT + Age + Tenure + Division + Gender + Value + Rank + Fit_u,
    Fit_u ~ Age + Gender + Value,
    PAT ~ Start + Enroll,
    Enroll ~ Fit_u,
    Start ~ Age,
    Pass ~ Fit_u + PAT,
    Tenure ~ Age,
    Division ~ Rank + Value,
    Rank ~ Tenure
  )


# Create a stylized graph
plot_dag_causal <-
  dag_causal %>% 
  tidy_dagitty() %>% 
  ggplot(aes(x = .data$x, y = .data$y, xend = .data$xend, yend = .data$yend)) +
  geom_dag_text(size = 12, color = colors_johnson[4], nudge_y = -.0185, nudge_x = -.000005, fontface = "italic", family = "cardo") +
  geom_dag_edges(
    curvature = .5, 
    start_cap = ggraph::circle(10, 'mm'),
    end_cap = ggraph::circle(10, 'mm'), 
    edge_color = "grey10", 
    edge_width = .25
  ) + 
  theme_dag_blank()

plot_dag_causal

# Save stylized graph to file
ggsave(plot = plot_dag_causal, here::here('output/dag-causal.jpg'), height = 4, width = 6)


