library(tidyverse)
library(here)
set.seed(2026)

n <- 200

adsl <- tibble(
  usubjid = sprintf("SUBJ%03d", 1:n),
  trt = sample(c("Control", "Treatment A"), n, replace = TRUE),
  age = round(rnorm(n, 62, 8)),
  sex = sample(c("Male", "Female"), n, replace = TRUE),
  ecog = sample(c("0", "1", "2"), n, replace = TRUE, prob = c(0.35, 0.50, 0.15)),
  cancer_stage = sample(c("III", "IV"), n, replace = TRUE, prob = c(0.25, 0.75)),
  ittfl = "Y",
  saffl = "Y"
)

write_csv(adsl, here("data/derived/adsl.csv"))

print(head(adsl))

options(repos = c(CRAN = "https://cloud.r-project.org"))
