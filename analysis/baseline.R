# Pooled descriptive fit after the GDP audit.
source("analysis/01-prepare.R")
baseline <- lm(asthma_prevalence ~ PM2.5, data = study)
print(table(study$Year[complete.cases(study[c("asthma_prevalence", "PM2.5")])]))
print(summary(baseline))
