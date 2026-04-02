
fit_prior <- 
  brm(
    bf(agility_z ~ 
         1 + 
         cohort_pat + 
         age_z + 
         tenure_z + 
         rank_ds1 + rank_ds2 + rank_dfc + rank_md + rank_cpl + rank_sgt + rank_lt + 
         gender_female + 
         division_patrol + division_court + division_sro + division_jail + division_training + division_cid + division_narco +
         year_two + 
         (1 | p | id)) + 
      bf(jump_z ~  
           1 + 
           cohort_pat + 
           age_z + 
           tenure_z + 
           rank_ds1 + rank_ds2 + rank_dfc + rank_md + rank_cpl + rank_sgt + rank_lt + 
           gender_female + 
           division_patrol + division_court + division_sro + division_jail + division_training + division_cid + division_narco +
           year_two + 
           (1 | p | id)) + 
      bf(row_z ~  
           1 + 
           cohort_pat + 
           age_z + 
           tenure_z + 
           rank_ds1 + rank_ds2 + rank_dfc + rank_md + rank_cpl + rank_sgt + rank_lt + 
           gender_female + 
           division_patrol + division_court + division_sro + division_jail + division_training + division_cid + division_narco +
           year_two + 
           (1 | p | id)) + 
      set_rescor(FALSE),
    prior = priors,
    sample_prior = 'only',
    data = data,
    family = gaussian(),
    chains = 4, cores = 4, warmup = 2000, iter = 6000, 
    file = here("models/fit-prior")
  )
