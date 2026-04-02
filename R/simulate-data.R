
set.seed(30144)
n <- 300

# outcome-specific coefficients
beta_cohort_pat      <- c(a = 0.5,  j = 0.3,  r = 0.2)
beta_age_z           <- c(a = 0.10, j = 0.08, r = 0.06)
beta_tenure_z        <- c(a = 0.05, j = 0.04, r = 0.03)
beta_race_black      <- c(a = 0.15, j = 0.13, r = 0.12)
beta_race_white      <- c(a = -0.15,j = -0.13,r = -0.12)
beta_rank_higher     <- c(a = 0.05, j = 0.03, r = 0.02)
beta_rank_lower      <- c(a = -0.05,j = -0.03,r = -0.02)
beta_division_patrol <- c(a = 0.10, j = 0.10, r = 0.10)
beta_division_jail   <- c(a = -0.10,j = -0.10,r = -0.10)
beta_gender_female   <- c(a = 0.01, j = 0.03, r = 0.02)
beta_year_2          <- c(a = 0.01, j = 0.01, r = 0.01)

# person-level random intercept covariance
Sigma_b <- matrix(
  c(1.0, 0.6, 0.5,
    0.6, 1.0, 0.4,
    0.5, 0.4, 1.0),
  nrow = 3, byrow = TRUE
)

# residual SDs, one per outcome
sigma_eps <- c(a = 0.7, j = 0.7, r = 0.7)

# simulate person-level data once
persons <-
  tibble(
    id = 1:n,
    cohort_pat = rbinom(n, 1, 0.5),
    age_z = rnorm(n, 0, 1),
    tenure_z = rnorm(n, 0, 1),
    race = sample(c("white", "Black", "other"), size = n, replace = TRUE),
    gender_female = rbinom(n, 1, 0.5),
    division = sample(c("patrol", "detective", "jail"), size = n, replace = TRUE),
    rank = sample(c("lower", "average", "higher"), size = n, replace = TRUE)
  ) %>%
  bind_cols(
    as_tibble(MASS::mvrnorm(n, mu = c(0, 0, 0), Sigma = Sigma_b)) %>%
      set_names(c("b_agility", "b_jump", "b_row"))
  )

# duplicate to long person-year format
data_sim <-
  persons %>%
  tidyr::crossing(year = c(1, 2)) %>%
  mutate(
    race_black = if_else(race == "Black", 1, 0) - 0.5,
    race_white = if_else(race == "white", 1, 0) - 0.5,
    rank_higher = if_else(rank == "higher", 1, 0) - 0.5,
    rank_lower = if_else(rank == "lower", 1, 0) - 0.5,
    division_patrol = if_else(division == "patrol", 1, 0) - 0.5,
    division_jail = if_else(division == "jail", 1, 0) - 0.5,
    gender_female = gender_female - 0.5,
    year_2 = if_else(year == 2, 1, 0) - 0.5,
    cohort_pat = cohort_pat - 0.5
  ) %>%
  mutate(
    agility_z =
      beta_cohort_pat["a"] * cohort_pat +
      beta_age_z["a"] * age_z +
      beta_tenure_z["a"] * tenure_z +
      beta_race_black["a"] * race_black +
      beta_race_white["a"] * race_white +
      beta_rank_higher["a"] * rank_higher +
      beta_rank_lower["a"] * rank_lower +
      beta_division_patrol["a"] * division_patrol +
      beta_division_jail["a"] * division_jail +
      beta_gender_female["a"] * gender_female +
      beta_year_2["a"] * year_2 +
      b_agility +
      rnorm(n(), 0, sigma_eps["a"]),
    
    jump_z =
      beta_cohort_pat["j"] * cohort_pat +
      beta_age_z["j"] * age_z +
      beta_tenure_z["j"] * tenure_z +
      beta_race_black["j"] * race_black +
      beta_race_white["j"] * race_white +
      beta_rank_higher["j"] * rank_higher +
      beta_rank_lower["j"] * rank_lower +
      beta_division_patrol["j"] * division_patrol +
      beta_division_jail["j"] * division_jail +
      beta_gender_female["j"] * gender_female +
      beta_year_2["j"] * year_2 +
      b_jump +
      rnorm(n(), 0, sigma_eps["j"]),
    
    row_z =
      beta_cohort_pat["r"] * cohort_pat +
      beta_age_z["r"] * age_z +
      beta_tenure_z["r"] * tenure_z +
      beta_race_black["r"] * race_black +
      beta_race_white["r"] * race_white +
      beta_rank_higher["r"] * rank_higher +
      beta_rank_lower["r"] * rank_lower +
      beta_division_patrol["r"] * division_patrol +
      beta_division_jail["r"] * division_jail +
      beta_gender_female["r"] * gender_female +
      beta_year_2["r"] * year_2 +
      b_row +
      rnorm(n(), 0, sigma_eps["r"])
  )
