# Run from the repository root in a fresh session.
source("analysis/01-prepare.R")
source("analysis/02-models.R")
stopifnot(nobs(baseline) == 9273, sum(is.na(study$PVR)) == 9,
          identical(results$n, c(3043L, 3022L, 2995L, 1121L, 1869L)),
          all(is.finite(results$estimate_pp)),
          all(results$lower_pp < results$estimate_pp & results$estimate_pp < results$upper_pp))
write.csv(results, "report/estimates.csv", row.names = FALSE)
source("analysis/03-report.R")
