

install.packages("tidyr")
library(tidyr)

merged_data <- full_join(data_asthma, data_PM2.5, by = c("CountyFIPS", "Year", "StateFIPS", "State", "County"))

# Name the two measures after joining the source tables.
merged_data <- merged_data %>%
  rename(asthma_prevalence = Value.x, PM2.5 = Value.y)

# Rows with missing values remain in this export.


# Install and load readr.
install.packages("readr")
library(readr)

# Export the merged asthma and PM2.5 data.
write_csv(merged_data, "/Users/zhengjiahong/Desktop/asthma and pm2.5.csv")



# Install and load the data preparation packages.
install.packages("readr")
install.packages("dplyr")
install.packages("tidyr")

library(readr)
library(dplyr)

# Skip the header and assign county and year column names.
wide_csv_data <- read_csv("/Users/zhengjiahong/Desktop/GDP.csv", skip = 1, col_names = c("County", "2018", "2019", "2020", "2021"))

# Preview the imported GDP data.
head(wide_csv_data)

# Remove thousands separators and convert GDP to numeric values.
wide_csv_data <- wide_csv_data %>%
  mutate(`2018` = as.numeric(gsub(",", "", `2018`)),
         `2019` = as.numeric(gsub(",", "", `2019`)),
         `2020` = as.numeric(gsub(",", "", `2020`)),
         `2021` = as.numeric(gsub(",", "", `2021`)))

# Check the converted values before reshaping to one row per county and year.
head(wide_csv_data)
long_csv_data <- wide_csv_data %>%
  pivot_longer(cols = -County, names_to = "Year", values_to = "GDP") %>%
  mutate(Year = as.numeric(Year))

# Read asthma and pollution observations in long format.
another_long_csv_data <- read_csv("asthma and pm2.5.csv")

merged_data <- right_join(GDP_long_csv_data, another_long_csv_data, by = c("County", "Year","State"))

# Save the joined county records.
write_csv(merged_data, "merged_data.csv")


# Install and load ggplot2.
install.packages("ggplot2")
library(ggplot2)



# Use transparent points to show where observations overlap.
ggplot(another_long_csv_data , aes(x = PM2.5, y = asthma_prevalence)) +
  geom_point(alpha = 0.1) +
  labs(title = "Asthma Prevalence vs PM2.5 by County",
       x = "PM2.5 Concentration",
       y = "Asthma Prevalence") +
  theme_minimal() +
  theme(legend.position = "none")

library(ggplot2)
model <- lm(asthma_prevalence~PM2.5, data=another_long_csv_data)
summary(model)
# Color observations by county.
# This historical plot assumes prevalence is on a percentage scale.
ggplot(another_long_csv_data, aes(x = PM2.5, y = asthma_prevalence, color = County)) +
  geom_point(alpha = 0.7) +
  labs(title = "Asthma Prevalence vs PM2.5 by County",
       x = "PM2.5 Concentration",
       y = "Asthma Prevalence") +
  scale_y_continuous(breaks = seq(6.7, 15.9, by = 0.1), limits = c(6.7, 15.9), labels = scales::percent_format(scale = 1)) +
  theme_minimal() +
  theme(legend.position = "none")


