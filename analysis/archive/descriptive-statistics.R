library(tidyverse)

# Use the merged county records.
data <- merged_data

# Calculate descriptive statistics.
summary_stats <- merged_data %>%
  summarise(
    mean_PM2.5 = mean(PM2.5, na.rm = TRUE),
    median_PM2.5 = median(PM2.5, na.rm = TRUE),
    sd_PM2.5 = sd(PM2.5, na.rm = TRUE),
    mean_GDP = mean(GDP, na.rm = TRUE),
    median_GDP = median(GDP, na.rm = TRUE),
    sd_GDP = sd(GDP, na.rm = TRUE),
    mean_asthma = mean(asthma_prevalence, na.rm = TRUE),
    median_asthma = median(asthma_prevalence, na.rm = TRUE),
    sd_asthma = sd(asthma_prevalence, na.rm = TRUE),
    mean_PVR = mean(PVR, na.rm = TRUE),
    median_PVR = median(PVR, na.rm = TRUE),
    sd_PVR = sd(PVR, na.rm = TRUE),
    mean_population = mean(population, na.rm = TRUE),
    median_population = median(population, na.rm = TRUE),
    sd_population = sd(population, na.rm = TRUE)
  )


# Inspect the summary statistics.
print(summary_stats)

# Plot the distribution as a histogram.
ggplot(data, aes(x = PM2.5)) +
  geom_histogram(binwidth = 1, fill = "blue", color = "white") +
  labs(title = "Histogram of PM2.5 Concentration", x = "PM2.5", y = "Frequency")

# Draw a scatterplot.
ggplot(data, aes(x = PM2.5, y = asthma_prevalence)) +
  geom_point() +
  labs(title = "Scatter Plot of PM2.5 vs Asthma Prevalence", x = "PM2.5", y = "Asthma Prevalence")



