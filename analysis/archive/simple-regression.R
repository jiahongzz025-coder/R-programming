# Install and load the required packages.
install.packages("tidyverse")
library(tidyverse)


data <- another_long_csv_data


# Fit a linear regression.
model <- lm(asthma_prevalence ~ PM2.5, data =data)

# Inspect the regression results.
summary(model)

# Plot the fitted relationship.
library(ggplot2)
ggplot(data, aes(x = PM2.5, y = asthma_prevalence)) +
  geom_point() +
  geom_smooth(method = "lm") +
  labs(title = "Linear Regression of Asthma Prevalence vs PM2.5",
       x = "PM2.5",
       y = "Asthma Prevalence")

