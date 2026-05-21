library(tidyverse)

set.seed(2026)

# Read ADSL
adsl <- read_csv("data/derived/adsl.csv")

# AE terms
ae_terms <- c(
  "Nausea",
  "Fatigue",
  "Anemia",
  "Headache",
  "Diarrhea",
  "Neutropenia"
)

# Create ADAE-like dataset
adae <- tibble(
  
  usubjid = sample(
    adsl$usubjid,
    600,
    replace = TRUE
  ),
  
  aeterm = sample(
    ae_terms,
    600,
    replace = TRUE
  ),
  
  aesev = sample(
    c("MILD", "MODERATE", "SEVERE"),
    600,
    replace = TRUE,
    prob = c(0.5, 0.35, 0.15)
  ),
  
  trtemfl = sample(
    c("Y", "N"),
    600,
    replace = TRUE,
    prob = c(0.85, 0.15)
  )
)


adae <- adae %>%
  left_join(
    adsl %>%
      select(usubjid, trt),
    by = "usubjid"
  ) %>% arrange(usubjid)

write_csv(
  adae,
  "data/derived/adae.csv"
)

# TEAE summary
teae_summary <- adae %>%
  filter(trtemfl == "Y") %>%
  group_by(trt) %>%
  summarise(
    n_patients = n_distinct(usubjid),
    .groups = "drop"
  )

print(teae_summary)

# AE term summary
ae_by_term <- adae %>%
  filter(trtemfl == "Y") %>%
  group_by(trt, aeterm) %>%
  summarise(
    n = n_distinct(usubjid),
    .groups = "drop"
  ) %>%
  arrange(
    trt,
    desc(n)
  )

print(ae_by_term)