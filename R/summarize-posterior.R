
# Contrast in means
## Given these are binary variables, the coefficients are equal to the contrast in means. 

posterior::summarise_draws()
draws_year_1 %>% posterior::summarise_draws()

mean_row <- mean(data$Row_m, na.rm = TRUE)
sd_row <- sd(data$Row_m, na.rm = TRUE)
mean_jump <- mean(data$SLJ_cm, na.rm = TRUE)
sd_jump <- sd(data$SLJ_cm, na.rm = TRUE)
mean_agility_log <- mean(data$mIAT_s_log, na.rm = TRUE)
sd_agility_log <- sd(data$mIAT_s_log, na.rm = TRUE)
mean_agility <- mean(data$mIAT_s, na.rm = TRUE)
sd_agility <- sd(data$mIAT_s, na.rm = TRUE)

data %>% ggplot(aes(mIAT_s)) + geom_histogram() + facet_grid(vars(cohort_pat))


draws_fit %>% 
  # convert back to original scale, which has meaning in this case
  mutate(
    b_agilityz_cohort_pat = exp((b_agilityz_cohort_pat * sd_agility_log)),
    b_jumpz_cohort_pat = (b_jumpz_cohort_pat * sd_jump), 
    b_rowz_cohort_pat = (b_rowz_cohort_pat * sd_row)
      ) %>% 
  summarise_draws(median = median,
                lower = ~quantile(.x, probs=0.05),
                upper = ~quantile(.x, probs=0.95)) %>% 
  filter(variable %in% c(
    'b_agilityz_cohort_pat', 'b_jumpz_cohort_pat', 'b_rowz_cohort_pat'
                         ))

draws_fit %>% 
  summarise_draws(median = median,
                  lower = ~quantile(.x, probs=0.05),
                  upper = ~quantile(.x, probs=0.95)) %>% 
  filter(variable %in% c(
    'b_agilityz_cohort_pat', 'b_jumpz_cohort_pat', 'b_rowz_cohort_pat'
  ))


# Percent of posterior distribution on the same side of 0 as the median --------
draws_fit %>% 
  select(b_agilityz_cohort_pat, b_jumpz_cohort_pat, b_rowz_cohort_pat) %>% 
  p_direction()

# Density value at the null divided by the density at MAP
## kind of like a p-value
draws_fit %>% 
  select(b_agilityz_cohort_pat, b_jumpz_cohort_pat, b_rowz_cohort_pat) %>% 
  p_pointnull()

# ROPE range of practical equivalence... ask SL what that might be
draws_fit %>% 
  select(b_agilityz_cohort_pat, b_jumpz_cohort_pat, b_rowz_cohort_pat) %>% 
  p_rope(range = c(-.1, .1))


