library(tidyverse)

set.seed(2026)

# Read ADSL
adsl <- read_csv("data/derived/adsl.csv")

# Simulate oncology response dataset
adrs <- adsl %>%
  mutate(
    bor = ifelse(
      trt == "Treatment A",
      sample(
        c("CR", "PR", "SD", "PD"),
        n(),
        replace = TRUE,
        prob = c(0.10, 0.40, 0.30, 0.20)
      ),
      sample(
        c("CR", "PR", "SD", "PD"),
        n(),
        replace = TRUE,
        prob = c(0.03, 0.20, 0.35, 0.42)
      )
    ),
    
    orrfl = ifelse(bor %in% c("CR", "PR"), "Y", "N"),
    dcrfl = ifelse(bor %in% c("CR", "PR", "SD"), "Y", "N")
  )

# Save ADRS
write_csv(adrs, "data/derived/adrs.csv")

# ORR summary
orr_summary <- adrs %>%
  group_by(trt) %>%
  summarise(
    n = n(),
    orr_n = sum(orrfl == "Y"),
    orr_pct = round(orr_n / n * 100, 1),
    .groups = "drop"
  )

print(orr_summary)

# DCR summary
dcr_summary <- adrs %>%
  group_by(trt) %>%
  summarise(
    n = n(),
    dcr_n = sum(dcrfl == "Y"),
    dcr_pct = round(dcr_n / n * 100, 1),
    .groups = "drop"
  )

print(dcr_summary)

# Fisher's exact test for ORR
orr_fisher <- fisher.test(
  table(adrs$trt, adrs$orrfl)
)

print(orr_fisher)