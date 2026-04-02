# Prepare the data for modeling

# Standardize continuous variables
data <-
  data %>% 
  mutate(mIAT_s_log = log(mIAT_s),
         agility_z = as.numeric(scale(mIAT_s_log)),
         jump_z = as.numeric(scale(SLJ_cm)),
         row_z = as.numeric(scale(Row_m)),
         age_z = as.numeric(scale(Age_yrs)),
         tenure_z = as.numeric(scale(YOS))
  )


# Lower case to make consistent with simulation ---------------------------
data <- data %>% rename(id = ID)

## Create a cohort variable based on start year
data <-
  data %>% 
  mutate(
    start_year = 2023 + TestDate - YOS, # the TestDate is either 1 for 2024 or 2 for 2025. So add it to 2023 then substract years of service
    cohort_pat = ifelse(start_year >= 2021, .5, -0.5),
    year_two = ifelse(TestDate == 2, .5, -0.5))


# Create dummy variables
data <-
  data %>%
  haven::as_factor() %>% 
  mutate(
    gender_female = ifelse(Sex == 'Female', .5, -0.5),
    division_patrol = ifelse(Division == "UPD, UPD-K9, Reserve, Traffic, SpecOps", .5, -0.5),
    division_court = ifelse(Division == "Court, Civil, or Comm.", .5, -0.5),
    division_sro = ifelse(Division == "SRO, SRO-K9", .5, -0.5),
    division_jail = ifelse(Division == "Jail, Transport", .5, -0.5),
    division_training = ifelse(Division == "Training", .5, -0.5),
    division_cid = ifelse(Division == "CID, MCU", .5, -0.5),
    division_narco = ifelse(Division == "Narcotics", .5, -0.5),
    division_warrants = ifelse(Division == "Warrants", .5, -0.5),
    rank_ds1 = ifelse(Rank == "DS1", .5, -0.5),
    rank_ds2 = ifelse(Rank == "DS2", .5, -0.5),
    rank_dfc = ifelse(Rank == "DFC", .5, -0.5),
    rank_md = ifelse(Rank == "MD", .5, -0.5),
    rank_cpl = ifelse(Rank == "Cpl", .5, -0.5),
    rank_sgt = ifelse(Rank == "Sgt", .5, -0.5),
    rank_lt = ifelse(Rank == "Lt", .5, -0.5),
    rank_capt = ifelse(Rank == "Capt", .5, -0.5)
    )
  

data %>% count(Rank)
