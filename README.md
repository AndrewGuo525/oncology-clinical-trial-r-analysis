# Oncology Clinical Trial Analysis in R

This project simulates an end-to-end oncology clinical trial analysis workflow using R.

The project constructs several ADaM-like datasets to perform:
- Overall survival analysis
- Tumor response analysis
- ORR and DCR derivation
- Safety summary
- Oncology visualizations

## Data

The project uses simulated clinical trial data, including:
- ADSL: subject-level analysis dataset
- ADTTE: time-to-event analysis dataset
- ADRS: tumor response analysis dataset
- ADAE: adverse event analysis dataset

## Methods

The analysis includes:
- Kaplan-Meier survival estimation
- Fisher's exact test for ORR comparison
- Oncology tumor response visualization
- Log-rank test
- Cox proportional hazards model
- Fisher's exact test
- Waterfall plot

## Tools

- R
- tidyverse
- survival
- survminer
- ggplot2
- gtsummary
- knitr
- rmarkdown

## Outputs

The project generates:
- Baseline characteristics table
- Kaplan-Meier overall survival curve
- Waterfall plot of tumor response
- ORR and DCR summaries
- Safety incidence summaries