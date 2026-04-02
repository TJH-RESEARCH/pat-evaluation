# DAG for adjusted association

# Specify the DAG
dag_assoc <- 
  dagify(
    Fit_o ~ Cohort + Age + Tenure + Division + Race + Gender + Rank,
    Cohort ~ Age + Tenure + Division + Race + Gender + Rank,
    Tenure ~ Age,
    Division ~ Rank,
    Rank ~ Tenure
  )



# Create a stylized graph
plot_dag_assoc <-
  dag_assoc %>% 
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

plot_dag_assoc

# Save stylized graph to file
ggsave(plot = plot_dag_assoc, here::here('output/dag-assoc.jpg'), height = 4, width = 6)
