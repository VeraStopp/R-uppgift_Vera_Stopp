# Summary statistics for charges based on smoking and chronic condition
lifestyle_factors <- insurance_costs %>%
  group_by(smoker, chronic_condition) %>%
  summarise(n = n(),
            mean = mean(charges, na.rm = TRUE),
            median = median(charges, na.rm = TRUE),
            sd = sd(charges, na.rm = TRUE),
            .groups = "drop")

# Summary statistics for charges based on age groups
age_groups_charges <- insurance_costs %>%
  group_by(age_group) %>%
  summarise(n = n(),
            mean = mean(charges, na.rm = TRUE),
            median = median(charges, na.rm = TRUE),
            max = max(charges, na.rm = TRUE),
            .groups = "drop"
            ) %>%
  arrange(mean)

# Independent T-test to determine if the difference in mean charges between smokers and non-smokers is statistically significant
smoking_p_test <- t.test(charges ~ smoker, data = insurance_costs)


