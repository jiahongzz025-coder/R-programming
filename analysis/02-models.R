baseline <- lm(asthma_prevalence ~ PM2.5, data = study)
annual <- function(d) lm(asthma_prevalence ~ PM2.5 + GDP * PVR, data = d)
subgroup <- function(d) lm(asthma_prevalence ~ PM2.5 + GDP * PVR + population, data = d)
fits <- c(lapply(split(study, study$Year), annual),
          list(Metro = subgroup(subset(study, Year == 2020 & rucc %in% 1:3)),
               Nonmetro = subgroup(subset(study, Year == 2020 & rucc %in% 4:9))))
results <- do.call(rbind, lapply(names(fits), function(label) {
  fit <- fits[[label]]
  ci <- confint(fit, "PM2.5") * 100
  data.frame(model = label, n = nobs(fit), estimate_pp = unname(coef(fit)["PM2.5"]) * 100,
             lower_pp = ci[1], upper_pp = ci[2], p = summary(fit)$coef["PM2.5", 4])
}))
print(results)
