
# 

priors <- c(
  # Correlation between random intercepts
  prior(lkj(2), class = "cor", group = "id"),
  
  # Global intercepts
  prior(student_t(3, 0, 1), class = "Intercept", resp = "agilityz"),
  prior(student_t(3, 0, 1), class = "Intercept", resp = "jumpz"),
  prior(student_t(3, 0, 1), class = "Intercept", resp = "rowz"),
  
  # coefficients
  prior(normal(0, 0.5), class = "b", resp = "agilityz"),
  prior(normal(0, 0.5), class = "b", resp = "jumpz"),
  prior(normal(0, 0.5), class = "b", resp = "rowz"),
  
  # random intercepts
  prior(normal(0, 0.5), class = "sd", group = "id", resp = "agilityz"),
  prior(normal(0, 0.5), class = "sd", group = "id", resp = "jumpz"),
  prior(normal(0, 0.5), class = "sd", group = "id", resp = "rowz"),
  
  # standard deviation of the normal outcomes
  prior(normal(0, 0.7), class = "sigma", resp = "agilityz"),
  prior(normal(0, 0.7), class = "sigma", resp = "jumpz"),
  prior(normal(0, 0.7), class = "sigma", resp = "rowz")
  
)
