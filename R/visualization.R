
data <- data %>% mutate(Cohort = ifelse(cohort_pat == -0.5, "No PAT", "PAT"))

data %>% 
  filter(!is.na(Cohort), TestDate == 2024) %>%
  ggplot(aes(Cohort, SLJ_cm, color = Cohort)) + 
  geom_boxplot(staplewidth = .5, color = 'black', alpha = 0) +
  geom_jitter(aes(shape = Sex), height = .1, width = .3, alpha = .5, size = 6) +
  theme_boxplot +
  MetBrewer::scale_color_met_d('Isfahan2') +
  labs(x = NULL, title = 'Standing Long Jump')

data %>% 
  filter(!is.na(Cohort), TestDate == 2024) %>%
  ggplot(aes(Cohort, Row_m, color = Cohort)) + 
  geom_boxplot(staplewidth = .5, color = 'black', alpha = 0) +
  geom_jitter(aes(shape = Sex), height = .1, width = .3, alpha = .5, size = 6) +
  theme_boxplot +
  MetBrewer::scale_color_met_d('Isfahan2') +
  labs(x = NULL, title = '4-Minute Row Distance')

data %>% 
  filter(!is.na(Cohort), TestDate == 2024) %>%
  ggplot(aes(Cohort, mIAT_s, color = Cohort)) + 
  geom_boxplot(staplewidth = .5, color = 'black', alpha = 0) +
  geom_jitter(aes(shape = Sex), height = .1, width = .3, alpha = .5, size = 6) +
  theme_boxplot +
  MetBrewer::scale_color_met_d('Isfahan2') +
  labs(x = NULL, title = 'Modified Illinois Agility Test')

data %>% 
  select(SLJ_cm, Height_cm, Weight_kg, Waist_cm, Sex) %>% 
  arrange(SLJ_cm)



draws_fit %>% 
  # convert back to original scale, which has meaning in this case
  # mutate(
  #   b_agilityz_cohort_pat = exp((b_agilityz_cohort_pat * sd_agility_log)),
  #   b_jumpz_cohort_pat = (b_jumpz_cohort_pat * sd_jump), 
  #   b_rowz_cohort_pat = (b_rowz_cohort_pat * sd_row)
  # ) %>% 
  select(b_agilityz_cohort_pat, b_jumpz_cohort_pat, b_rowz_cohort_pat) %>% 
  pivot_longer(everything()) %>% 
  ggplot(aes(value, fill = name)) +
  geom_density() + 
  facet_grid(~name)

