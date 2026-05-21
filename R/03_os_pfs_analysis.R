library(tidyverse)
library(survival)
library(survminer)

# Read ADTTE OS dataset
adtte_os <- read_csv("data/derived/adtte_os.csv")

# Kaplan-Meier
fit_os <- survfit(
  Surv(aval, cnsr == 0) ~ trt,
  data = adtte_os
)

# KM plot
km_os_plot <- ggsurvplot(
  fit_os,
  data = adtte_os,
  risk.table = TRUE,
  pval = TRUE,
  conf.int = TRUE,
  xlab = "Time (Months)",
  ylab = "Overall Survival Probability",
  legend.title = "Treatment",
  title = "Kaplan-Meier Plot for Overall Survival"
)

ggsave(
  filename = "output/figures/km_os_plot.png",
  plot = km_os_plot$plot,
  width = 8,
  height = 6
)

print(km_os_plot)

# Cox proportional hazards model
cox_os <- coxph(
  Surv(aval, cnsr == 0) ~ trt,
  data = adtte_os
)

summary(cox_os)