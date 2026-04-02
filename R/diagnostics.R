pars <- c(
  "b_agilityz_Intercept",
  "b_jumpz_Intercept",
  "b_rowz_Intercept",
  "b_agilityz_cohort_pat",
  "b_jumpz_cohort_pat",
  "b_rowz_cohort_pat"
)

# Caterpillar Plots
draws_fit %>% 
  pivot_longer(-c(.chain, .iteration, .draw)) %>% 
  filter(name %in% pars) %>% 
  ggplot(aes(.iteration, value, color = .chain)) +
    geom_line() +
    facet_grid(vars(name))
