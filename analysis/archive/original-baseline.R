# Run from the repository root with Rscript --vanilla analysis/baseline.R
workspace <- new.env(parent = emptyenv())
load("data/research-workspace.RData", envir = workspace)
observations <- workspace$merged_data
stopifnot(all(c("Year", "PM2.5", "asthma_prevalence") %in% names(observations)))
included <- complete.cases(observations[c("PM2.5", "asthma_prevalence")])
print(table(observations$Year[included]))
baseline <- lm(asthma_prevalence ~ PM2.5, data = observations, na.action = na.omit)
print(summary(baseline))
