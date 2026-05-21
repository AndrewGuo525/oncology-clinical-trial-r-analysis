library(tidyverse)

set.seed(2026)

# Read ADSL

adsl <- read_csv("data/derived/adsl.csv")

# Build ADTTE OS dataset

adtte_os <- adsl %>%
  mutate(
    
    aval = ifelse(
      trt == "Treatment A",
      rexp(n(), rate = 0.05),
      rexp(n(), rate = 0.08)
    ),
    
    aval = round(aval, 1),
    
    cnsr = sample(
      c(0, 1),
      n(),
      replace = TRUE,
      prob = c(0.7, 0.3)
    ),
    
    param = "Overall Survival"
  )

# Save dataset

write_csv(
  adtte_os,
  "data/derived/adtte_os.csv"
)

print(head(adtte_os))