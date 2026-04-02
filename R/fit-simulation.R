
fit_sim <- 
  brm(
    bf(agility_z ~ 
         1 + 
         cohort_pat + 
         age_z + 
         tenure_z + 
         rank_higher + 
         rank_lower + 
         gender_female + 
         division_jail + 
         division_patrol + 
         race_black + 
         race_white + 
         year_2 + 
         (1 | p |id)) + 
      bf(jump_z ~  
           1 + 
           cohort_pat + 
           age_z + 
           tenure_z + 
           rank_higher + 
           rank_lower + 
           gender_female + 
           division_jail + 
           division_patrol + 
           race_black + 
           race_white + 
           year_2 + 
           (1 | p |id)) + 
      bf(row_z ~  
           1 + 
           cohort_pat + 
           age_z + 
           tenure_z + 
           rank_higher + 
           rank_lower + 
           gender_female + 
           division_jail + 
           division_patrol + 
           race_black + 
           race_white + 
           year_2 + 
           (1 | p | id)) + 
      set_rescor(FALSE),
    prior = priors,
    data = data_sim,
    family = gaussian(),
    chains = 2, cores = 2, warmup = 500, iter = 2000,
    file = here("models/fit-sim")
  )
