
# Bivariate ---------------------------------------------------------------
fit_bi %>% 
  tidy_draws() %>% 
  mutate(
    b_agilityz_cohort_pat = (b_agilityz_cohort_pat * sd_agility),
    b_jumpz_cohort_pat = (b_jumpz_cohort_pat * sd_jump), 
    b_rowz_cohort_pat = (b_rowz_cohort_pat * sd_row),
    b_pushupz_cohort_pat = (b_pushupz_cohort_pat * sd_pushups),
    b_plankz_cohort_pat = (b_plankz_cohort_pat * sd_plank)
  ) %>% 
  summarise_draws(median = median,
                  lower = ~quantile(.x, probs=0.05),
                  upper = ~quantile(.x, probs=0.95)
  ) %>% 
  filter(variable %in% c(
    'b_agilityz_cohort_pat', 'b_jumpz_cohort_pat', 'b_rowz_cohort_pat',
    'b_pushupz_cohort_pat', 'b_plankz_cohort_pat'
  ))



# Year 1 Only  ---------------------------------------------------------------
fit_year_1 %>% 
  tidy_draws() %>% 
  mutate(
    b_agilityz_cohort_pat = (b_agilityz_cohort_pat * sd_agility),
    b_jumpz_cohort_pat = (b_jumpz_cohort_pat * sd_jump), 
    b_rowz_cohort_pat = (b_rowz_cohort_pat * sd_row),
    b_pushupz_cohort_pat = (b_pushupz_cohort_pat * sd_pushups),
    b_plankz_cohort_pat = (b_plankz_cohort_pat * sd_plank)
  ) %>% 
  summarise_draws(median = median,
                  lower = ~quantile(.x, probs=0.05),
                  upper = ~quantile(.x, probs=0.95)
  ) %>% 
  filter(variable %in% c(
    'b_agilityz_cohort_pat', 'b_jumpz_cohort_pat', 'b_rowz_cohort_pat',
    'b_pushupz_cohort_pat', 'b_plankz_cohort_pat'
  ))


# First Observation  ---------------------------------------------------------------
fit_first_obs %>% 
  tidy_draws() %>% 
  mutate(
    b_agilityz_cohort_pat = (b_agilityz_cohort_pat * sd_agility),
    b_jumpz_cohort_pat = (b_jumpz_cohort_pat * sd_jump), 
    b_rowz_cohort_pat = (b_rowz_cohort_pat * sd_row),
    b_pushupz_cohort_pat = (b_pushupz_cohort_pat * sd_pushups),
    b_plankz_cohort_pat = (b_plankz_cohort_pat * sd_plank)
  ) %>% 
  summarise_draws(median = median,
                  lower = ~quantile(.x, probs=0.05),
                  upper = ~quantile(.x, probs=0.95)
  ) %>% 
  filter(variable %in% c(
    'b_agilityz_cohort_pat', 'b_jumpz_cohort_pat', 'b_rowz_cohort_pat',
    'b_pushupz_cohort_pat', 'b_plankz_cohort_pat'
  ))



# Height  ---------------------------------------------------------------
fit_height %>% 
  tidy_draws() %>% 
  mutate(
    b_agilityz_cohort_pat = (b_agilityz_cohort_pat * sd_agility),
    b_jumpz_cohort_pat = (b_jumpz_cohort_pat * sd_jump), 
    b_rowz_cohort_pat = (b_rowz_cohort_pat * sd_row),
    b_pushupz_cohort_pat = (b_pushupz_cohort_pat * sd_pushups),
    b_plankz_cohort_pat = (b_plankz_cohort_pat * sd_plank)
  ) %>% 
  summarise_draws(median = median,
                  lower = ~quantile(.x, probs=0.05),
                  upper = ~quantile(.x, probs=0.95)
  ) %>% 
  filter(variable %in% c(
    'b_agilityz_cohort_pat', 'b_jumpz_cohort_pat', 'b_rowz_cohort_pat',
    'b_pushupz_cohort_pat', 'b_plankz_cohort_pat'
  ))




# Weight  ---------------------------------------------------------------
fit_weight %>% 
  tidy_draws() %>% 
  mutate(
    b_agilityz_cohort_pat = (b_agilityz_cohort_pat * sd_agility),
    b_jumpz_cohort_pat = (b_jumpz_cohort_pat * sd_jump), 
    b_rowz_cohort_pat = (b_rowz_cohort_pat * sd_row),
    b_pushupz_cohort_pat = (b_pushupz_cohort_pat * sd_pushups),
    b_plankz_cohort_pat = (b_plankz_cohort_pat * sd_plank)
  ) %>% 
  summarise_draws(median = median,
                  lower = ~quantile(.x, probs=0.05),
                  upper = ~quantile(.x, probs=0.95)
  ) %>% 
  filter(variable %in% c(
    'b_agilityz_cohort_pat', 'b_jumpz_cohort_pat', 'b_rowz_cohort_pat',
    'b_pushupz_cohort_pat', 'b_plankz_cohort_pat'
  ))



# Weight  ---------------------------------------------------------------
fit_waist_height %>% 
  tidy_draws() %>% 
  mutate(
    b_agilityz_cohort_pat = (b_agilityz_cohort_pat * sd_agility),
    b_jumpz_cohort_pat = (b_jumpz_cohort_pat * sd_jump), 
    b_rowz_cohort_pat = (b_rowz_cohort_pat * sd_row),
    b_pushupz_cohort_pat = (b_pushupz_cohort_pat * sd_pushups),
    b_plankz_cohort_pat = (b_plankz_cohort_pat * sd_plank)
  ) %>% 
  summarise_draws(median = median,
                  lower = ~quantile(.x, probs=0.05),
                  upper = ~quantile(.x, probs=0.95)
  ) %>% 
  filter(variable %in% c(
    'b_agilityz_cohort_pat', 'b_jumpz_cohort_pat', 'b_rowz_cohort_pat',
    'b_pushupz_cohort_pat', 'b_plankz_cohort_pat'
  ))


# Year 2 ------------------------------------------------------------------
fit_year_2 %>% 
  tidy_draws() %>% 
  mutate(
    b_agilityz_cohort_pat = (b_agilityz_cohort_pat * sd_agility),
    b_jumpz_cohort_pat = (b_jumpz_cohort_pat * sd_jump), 
    b_rowz_cohort_pat = (b_rowz_cohort_pat * sd_row),
    b_pushupz_cohort_pat = (b_pushupz_cohort_pat * sd_pushups),
    b_plankz_cohort_pat = (b_plankz_cohort_pat * sd_plank)
  ) %>% 
  summarise_draws(median = median,
                  lower = ~quantile(.x, probs=0.05),
                  upper = ~quantile(.x, probs=0.95)
  ) %>% 
  filter(variable %in% c(
    'b_agilityz_cohort_pat', 'b_jumpz_cohort_pat', 'b_rowz_cohort_pat',
    'b_pushupz_cohort_pat', 'b_plankz_cohort_pat'
  ))



# Less Restrictive Priors on Beta -----------------------------------------
fit_loose %>% 
  tidy_draws() %>% 
  mutate(
    b_agilityz_cohort_pat = (b_agilityz_cohort_pat * sd_agility),
    b_jumpz_cohort_pat = (b_jumpz_cohort_pat * sd_jump), 
    b_rowz_cohort_pat = (b_rowz_cohort_pat * sd_row),
    b_pushupz_cohort_pat = (b_pushupz_cohort_pat * sd_pushups),
    b_plankz_cohort_pat = (b_plankz_cohort_pat * sd_plank)
  ) %>% 
  summarise_draws(median = median,
                  lower = ~quantile(.x, probs=0.05),
                  upper = ~quantile(.x, probs=0.95)
  ) %>% 
  filter(variable %in% c(
    'b_agilityz_cohort_pat', 'b_jumpz_cohort_pat', 'b_rowz_cohort_pat',
    'b_pushupz_cohort_pat', 'b_plankz_cohort_pat'
  ))


fit_loose %>% 
  tidy_draws() %>% 
  summarise_draws(median = median,
                  lower = ~quantile(.x, probs=0.05),
                  upper = ~quantile(.x, probs=0.95)
  ) %>% 
  filter(variable %in% c(
    'b_agilityz_cohort_pat', 'b_jumpz_cohort_pat', 'b_rowz_cohort_pat',
    'b_pushupz_cohort_pat', 'b_plankz_cohort_pat'
  ))


