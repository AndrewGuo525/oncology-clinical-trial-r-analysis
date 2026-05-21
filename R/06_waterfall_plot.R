library(tidyverse)

set.seed(2026)

# Read ADSL
adsl <- read_csv("data/derived/adsl.csv")

# Simulate tumor percent change
wf_data <- adsl %>%
  
  mutate(
    
    pct_change = ifelse(
      
      trt == "Treatment A",
      
      rnorm(
        n(),
        mean = -35,
        sd = 25
      ),
      
      rnorm(
        n(),
        mean = 5,
        sd = 30
      )
    )
  )

wf_data <- wf_data %>%
  
  arrange(pct_change) %>%
  
  mutate(
    patient_order = row_number()
  )

wf_plot <- ggplot(
  wf_data,
  aes(
    x = patient_order,
    y = pct_change,
    fill = trt
  )
) +
  
  geom_col() +
  
  geom_hline(
    yintercept = -30,
    linetype = "dashed",
    color = "blue"
  ) +
  
  geom_hline(
    yintercept = 20,
    linetype = "dashed",
    color = "red"
  ) +
  
  labs(
    title = "Waterfall Plot of Tumor Response",
    x = "Subjects",
    y = "Best Percent Change from Baseline (%)"
  ) +
  
  theme_minimal()

print(wf_plot)
ggsave(
  filename = "output/figures/waterfall_plot.png",
  plot = wf_plot,
  width = 10,
  height = 6
)