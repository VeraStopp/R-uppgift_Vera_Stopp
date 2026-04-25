# Create a box plot to compare distribution of charges between smokers and non-smokers
p_smoking_charges <- ggplot(insurance_costs, aes(x = smoker, y = charges, fill = smoker)) +
  geom_boxplot(alpha = 0.7) +
  scale_fill_manual(values = c("no" = "green", "yes" = "red")) +
  labs(
    title = "Comparison of Insurance Charges by Smoking Status",
    x = "Smoker Status",
    y = "Insurance Charges"
  )

# Create a scatter plot to visualize the relationship between charges and age
p_age_charges <- ggplot(insurance_costs, aes(x = age, y = charges)) +
  geom_point(color = "blue", size = 2, alpha = 0.6) +
  geom_smooth(method = "lm", se = FALSE, color = "black") +
  labs(
    title = "Analysis of Insurance Charges by Age",
    x = "Age (Years)",
    y = "Insurance Charges"
  ) +
  theme_minimal()

# Create a scatter plot to visualize the relationship between charges and BMI
p_bmi_charges <- ggplot(insurance_costs, aes(x = bmi, y = charges)) +
  geom_point(color = "red", size = 2, alpha = 0.6) +
  geom_smooth(method = "lm", se = FALSE, color = "black") +
  labs(
    title = "Analysis of Insurance Charges by BMI",
    x = "BMI",
    y = "Insurance Charges"
  ) +
  theme_minimal()

