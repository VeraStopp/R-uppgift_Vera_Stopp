library(tidyverse)
# Build different Linear Regression models to predict charges
reg_model_1 <- lm(
  charges ~ smoker, data = insurance_costs
)

reg_model_2 <- lm(
  charges ~ smoker + chronic_condition, data = insurance_costs
)

reg_model_3 <- lm(
  charges ~ age + smoker + chronic_condition + bmi + prior_claims, 
  data = insurance_costs
)

# Compare the Linear Regression models based om adjusted R-squared
comparing_models <- tibble(
  model = c(
    "Model 1: smoker",
    "Model 2: + chronic_condition",
    "Model 3: + age + bmi + prior_claims"
  ),
  r_squared = c(
    summary(reg_model_1)$r.squared,
    summary(reg_model_2)$r.squared,
    summary(reg_model_3)$r.squared
  ),
  adjusted_r_squared = c(
    summary(reg_model_1)$adj.r.squared,
    summary(reg_model_2)$adj.r.squared,
    summary(reg_model_3)$adj.r.squared
  )
)

