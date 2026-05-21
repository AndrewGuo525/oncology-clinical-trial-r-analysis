age_summary <- adsl %>%
  
  group_by(trt) %>%
  
  summarise(
    
    n = n(),
    
    mean_age = round(
      mean(age),
      1
    ),
    
    sd_age = round(
      sd(age),
      1
    ),
    
    .groups = "drop"
  )

print(age_summary)

sex_summary <- adsl %>%
  
  group_by(
    trt,
    sex
  ) %>%
  
  summarise(
    
    n = n(),
    
    .groups = "drop"
  ) %>%
  
  group_by(trt) %>%
  
  mutate(
    
    pct = round(
      n / sum(n) * 100,
      1
    )
  )
print(sex_summary)

ecog_summary <- adsl %>%
  
  group_by(
    trt,
    ecog
  ) %>%
  
  summarise(
    
    n = n(),
    
    .groups = "drop"
  ) %>%
  
  group_by(trt) %>%
  
  mutate(
    
    pct = round(
      n / sum(n) * 100,
      1
    )
  )

print(ecog_summary)


stage_summary <- adsl %>%
  
  group_by(
    trt,
    cancer_stage
  ) %>%
  
  summarise(
    
    n = n(),
    
    .groups = "drop"
  ) %>%
  
  group_by(trt) %>%
  
  mutate(
    
    pct = round(
      n / sum(n) * 100,
      1
    )
  )

print(stage_summary)

# Format age row
age_table <- age_summary %>%
  mutate(
    variable = "Age, mean (SD)",
    value = paste0(mean_age, " (", sd_age, ")")
  ) %>%
  select(variable, trt, value)

# Format sex rows
sex_table <- sex_summary %>%
  mutate(
    variable = paste0("Sex: ", sex),
    value = paste0(n, " (", pct, "%)")
  ) %>%
  select(variable, trt, value)

# Format ECOG rows
ecog_table <- ecog_summary %>%
  mutate(
    variable = paste0("ECOG: ", ecog),
    value = paste0(n, " (", pct, "%)")
  ) %>%
  select(variable, trt, value)

# Format stage rows
stage_table <- stage_summary %>%
  mutate(
    variable = paste0("Cancer Stage: ", cancer_stage),
    value = paste0(n, " (", pct, "%)")
  ) %>%
  select(variable, trt, value)

# Combine all rows
baseline_table <- bind_rows(
  age_table,
  sex_table,
  ecog_table,
  stage_table
) %>%
  pivot_wider(
    names_from = trt,
    values_from = value
  )

print(baseline_table)

# Save table
write_csv(
  baseline_table,
  "output/tables/baseline_table.csv"
)