# --- Data Exploration ---
glimpse(insurance_cost_raw)
summary(insurance_cost_raw)
colSums(is.na(insurance_cost_raw)) # Checking for missing values

# Examine unique values in categorical variables to identify inconsistencies
insurance_cost_raw %>%
  count(sex)
insurance_cost_raw %>%
  count(region) 
insurance_cost_raw %>%
  count(smoker) 
insurance_cost_raw %>%
  count(chronic_condition)
insurance_cost_raw %>%
  count(exercise_level)
insurance_cost_raw %>%
  count(plan_type)

# --- Data Cleaning and Formatting ---
relationen
insurance_costs %>%
  count(sex)
insurance_costs %>%
  count(region) 
insurance_costs %>%
  count(smoker) 
insurance_costs %>%
  count(chronic_condition)
insurance_costs %>%
  count(exercise_level)
insurance_costs %>%
  count(plan_type)

# --- Taking Care of Missing Values ---
insurance_costs <- insurance_costs %>%
  mutate(
    # Impute missing annual_checkups with median 
    annual_checkups = if_else(
      is.na(annual_checkups),
      median(annual_checkups, na.rm = TRUE),
      annual_checkups
    ),
    # Impoute missing BMI with mean
    bmi = if_else(
      is.na(bmi),
      mean(bmi, na.rm = TRUE),
      bmi
    )
  )

colSums(is.na(insurance_costs))

# --- Creating New Variable ---
insurance_costs <- insurance_costs %>%
  mutate(age_group = case_when(
    age < 30 ~ "Young",
    age < 50 ~ "Middle",
    TRUE ~ "Older"
  ))

# ibland är relationen inte linjär utan konstanden kan öka kraftigt efter en viss ålder