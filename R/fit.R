

# Fit the model
fit <- 
  brm(
    bf(agility_z ~ 
         1 + 
         cohort_pat + 
         age_z + 
         tenure_z + 
         rank_ds1 + # rank_ds2 + rank_dfc + # rank_md + # rank_cpl + rank_sgt + rank_lt + 
         gender_female + 
         #division_patrol + #division_court + division_sro + division_jail + # division_training + division_cid + division_narco +
         year_two + 
         (1 | p | id)) + 
      bf(jump_z ~  
           1 + 
           cohort_pat + 
           age_z + 
           tenure_z + 
           rank_ds1 + # rank_ds2 + rank_dfc + #rank_md + # rank_cpl + rank_sgt + rank_lt + 
           gender_female + 
           #division_patrol + #division_court + division_sro + division_jail + # division_training + division_cid + division_narco +
           year_two + 
           (1 | p | id)) + 
      bf(row_z ~  
           1 + 
           cohort_pat + 
           age_z + 
           tenure_z +  
           rank_ds1 + # rank_ds2 + rank_dfc + #rank_md + # rank_cpl + rank_sgt + rank_lt + 
           gender_female + 
           #division_patrol + #division_court + division_sro + division_jail + # division_training + division_cid + division_narco +
           year_two + 
           (1 | p | id)) + 
      set_rescor(FALSE),
    prior = priors,
    data = data,
    family = gaussian(),
    chains = 4, cores = 4, warmup = 2000, iter = 6000, 
    file = here("models/fit"),
    control = list(adapt_delta = 0.999, max_treedepth = 15)
  )

draws_fit <- fit %>% tidy_draws()



# Robust to Year 1 only? --------------------------------------------------

priors_year_1 <- 
  c(
    
    # Global intercepts
    prior(student_t(3, 0, 1), class = "Intercept", resp = "agilityz"),
    prior(student_t(3, 0, 1), class = "Intercept", resp = "jumpz"),
    prior(student_t(3, 0, 1), class = "Intercept", resp = "rowz"),
    
    # coefficients
    prior(normal(0, 0.5), class = "b", resp = "agilityz"),
    prior(normal(0, 0.5), class = "b", resp = "jumpz"),
    prior(normal(0, 0.5), class = "b", resp = "rowz"),
    
    # standard deviation of the normal outcomes
    prior(normal(0, 0.7), class = "sigma", resp = "agilityz"),
    prior(normal(0, 0.7), class = "sigma", resp = "jumpz"),
    prior(normal(0, 0.7), class = "sigma", resp = "rowz")
  )

# Fit the model
fit_year_1 <- 
  brm(
    bf(agility_z ~ 1 + cohort_pat + age_z + tenure_z + rank_ds1 + gender_female) +
      bf(jump_z ~  1 + cohort_pat + age_z + tenure_z + rank_ds1 + gender_female) + 
      bf(row_z ~  1 + cohort_pat + age_z + tenure_z +  rank_ds1 + gender_female) + 
      set_rescor(FALSE),
    prior = priors_year_1,
    data = data,
    family = gaussian(),
    chains = 4, cores = 4, warmup = 2000, iter = 6000, 
    file = here("models/fit-year-1"),
    control = list(adapt_delta = 0.999, max_treedepth = 15)
  )

draws_year_1 <- fit_year_1 %>% tidy_draws()
