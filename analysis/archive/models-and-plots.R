library(ggplot2)

# Plot county observations and the unadjusted linear fit.
ggplot(merged_data, aes(x = PM2.5, y = asthma_prevalence)) +
  geom_point() +  # Show individual observations.
  geom_smooth(method = "lm", se = FALSE, color = "red") +  # Omit the confidence band.
  labs(title = "Scatter Plot of PM2.5 vs Asthma Prevalence",
       x = "PM2.5 (μg/m³)",
       y = "Asthma Prevalence (%)") +
  theme_minimal()




# Simple linear regression
install.packages("ggplot2")
library(ggplot2)

data <- merged_data
# Estimate the unadjusted association with PM2.5.
model <- lm(asthma_prevalence ~ PM2.5, data = data)

# Inspect the model summary.
summary(model)



# Multiple regression
library(ggplot2)

# Use the merged county records.
data <- merged_data

# Check the storage type of population.y.
class(data$population.y)

# Remove thousands separators before converting population to numbers.
data$population.y <- as.numeric(gsub(",", "", data$population.y))

# Allow the GDP slope to vary with population.
model_interaction <- lm(asthma_prevalence ~ PM2.5 + GDP * population.y, data = data)

# Inspect the model summary.
summary(model_interaction)

# Check predictors for multicollinearity.
install.packages("car")
library(car)
vif(model_interaction)


# Generalized additive model
# Install and load mgcv.
install.packages("mgcv")
library(mgcv)

# Use PM2.5, GDP and population as smooth predictors.
# This step requires the numeric population values prepared above.

# Fit the adjusted model.
gam_model <- gam(asthma_prevalence ~ s(PM2.5) + s(GDP) + s(population.y), data = data)

# Plot the estimated smooth terms.
plot(gam_model, pages = 1, scheme = 1, shade = TRUE, scale = 0)



# Metro and nonmetro subgroups
# Use the 2023 Rural-Urban Continuum Codes in merged_data.
# Codes 1-3 identify metro counties and 4-9 identify nonmetro counties.

# Check the storage type of population.y.
class(merged_data$population.y)

# Strip commas before converting population to numbers.
merged_data$population.y <- as.numeric(gsub(",", "", merged_data$population.y))

# Fit the full sample model.
lm_model_full <- lm(asthma_prevalence ~ PM2.5 + GDP * population.y + Rural_Urban_Continuum_Code_2023, data = merged_data)
summary(lm_model_full)

# Fit the model for metro counties.
metro_data <- subset(merged_data, Rural_Urban_Continuum_Code_2023 %in% 1:3)
lm_model_metro <- lm(asthma_prevalence ~ PM2.5 + GDP * population.y, data = metro_data)
summary(lm_model_metro)

# Fit the model for nonmetro counties.
nonmetro_data <- subset(merged_data, Rural_Urban_Continuum_Code_2023 %in% 4:9)
lm_model_nonmetro <- lm(asthma_prevalence ~ PM2.5 + GDP * population.y, data = nonmetro_data)
summary(lm_model_nonmetro)





# Mixed effects
install.packages(tidyverse)
install.packages(lme4)
library(tidyverse)
library(lme4)

# Use the merged county records.
data <- merged_data

# Inspect the input data.
head(data)

# Fit random intercepts for county and year.
mixed_model <- lmer(asthma_prevalence ~ PM2.5 + GDP + (1 | CountyFIPS) + (1 | Year), data = data)

# Inspect the model summary.
summary(mixed_model)

# Check model fit.
plot(mixed_model)


# Residual diagnostics
# Load the modeling packages.
library(tidyverse)
library(lme4)
library(nlme)

# Use the merged county records.
data <- merged_data

# Inspect the input data.
head(data)

# Fit random intercepts for county and year.
mixed_model <- lmer(asthma_prevalence ~ PM2.5 + GDP + (1 | CountyFIPS) + (1 | Year), data = data)

# Inspect the model summary.
summary(mixed_model)

# Check residual autocorrelation.
acf(residuals(mixed_model))
pacf(residuals(mixed_model))

# Within-county serial correlation
library(tidyverse)
library(lme4)
library(nlme)

# Use the merged county records.
data <- merged_data

# Inspect the input data.
head(data)

# Keep rows with complete data across all columns.
data_clean <- data[complete.cases(data), ]

# Fit generalized least squares with AR(1) errors within counties.
mixed_model_ar1 <- gls(asthma_prevalence ~ PM2.5 + GDP, 
                       data = data_clean, 
                       correlation = corAR1(form = ~ Year | CountyFIPS))

# Inspect the model summary.
summary(mixed_model_ar1)

# Check model fit.
plot(mixed_model_ar1)


# Annual linear regressions
library(dplyr)
library(ggplot2)
library(car)

# Use the merged county records.
data <- merged_data

# Strip commas before converting population to numbers.
data$population.y <- as.numeric(gsub(",", "", data$population.y))

# Split the data by year.
data_2018 <- data %>% filter(Year == 2018)
data_2019 <- data %>% filter(Year == 2019)
data_2020 <- data %>% filter(Year == 2020)

# Report coefficients and variance inflation factors for each year.
fit_model <- function(data_year) {
  model <- lm(asthma_prevalence ~ PM2.5 + GDP + PVR, data = data_year)  # Adjust for social vulnerability rank.
  print(summary(model))
  print(vif(model))
}

# Fit separate models for 2018, 2019 and 2020.
cat("Model for 2018:\n")
fit_model(data_2018)

cat("Model for 2019:\n")
fit_model(data_2019)

cat("Model for 2020:\n")
fit_model(data_2020)

# Pool years without including a year term.
model_full <- lm(asthma_prevalence ~ PM2.5 + GDP + PVR, data = data)  # Adjust for social vulnerability rank.

# Inspect the model summary.
summary(model_full)


# Inspect the year coefficient from a separately fitted trend model.
time_coef <- summary(model_time_trend)$coefficients["Year",]
print(time_coef)

# Plot prevalence over time.
ggplot(data, aes(x = Year, y = asthma_prevalence)) +
  geom_point() +
  geom_smooth(method = "lm") +
  labs(title = "Asthma Prevalence Over Time",
       y = "Asthma Prevalence")

  # GDP and social vulnerability interaction
library(dplyr)
library(ggplot2)
library(car)

# Use the merged county records.
data <- merged_data



# Split the data by year.
data_2018 <- data %>% filter(Year == 2018)
data_2019 <- data %>% filter(Year == 2019)
data_2020 <- data %>% filter(Year == 2020)

# Report coefficients and variance inflation factors for each year.
fit_model <- function(data_year) {
  model <- lm(asthma_prevalence ~ PM2.5 + GDP + PVR + GDP:PVR, data = data_year)
  print(summary(model))
  print(vif(model))
}

# Fit separate models for 2018, 2019 and 2020.
cat("Model for 2018:\n")
fit_model(data_2018)

cat("Model for 2019:\n")
fit_model(data_2019)

cat("Model for 2020:\n")
fit_model(data_2020)

# Pool years with a GDP-by-PVR interaction and no year term.
model_full <- lm(asthma_prevalence ~ PM2.5 + GDP + PVR + GDP:PVR, data = data)

# Inspect the model summary.
summary(model_full)


# Metro and nonmetro subgroups
# Convert population to numeric values.
merged_data$population <- as.numeric(gsub(",", "", merged_data$population))

# Fit the full sample model.
lm_model_full <- lm(asthma_prevalence ~ PM2.5 + GDP + PVR + population+GDP:PVR , data = merged_data)
summary(lm_model_full)

# Fit the model for metro counties.
metro_data <- subset(merged_data, Rural_Urban_Continuum_Code_2023 %in% 1:3)
lm_model_metro <- lm(asthma_prevalence ~ PM2.5 + GDP + PVR + population+GDP:PVR  , data = metro_data)
summary(lm_model_metro)

# Fit the model for nonmetro counties.
nonmetro_data <- subset(merged_data, Rural_Urban_Continuum_Code_2023 %in% 4:9)
lm_model_nonmetro <- lm(asthma_prevalence ~ PM2.5 + GDP + PVR + population+GDP:PVR  , data = nonmetro_data)
summary(lm_model_nonmetro)

