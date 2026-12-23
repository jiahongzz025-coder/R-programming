# Load the required packages.
library(dplyr)
library(stringr)

# Use data.csv and POP2csv.csv as inputs.
data <- merged_data
population <- read.csv("/Users/zhengjiahong/Desktop/POP2csv.csv", skip = 4)  # Skip the first four rows.

# Select the columns needed for the join.
population <- population %>%
  select(FIPStxt, POP_ESTIMATE_2020, POP_ESTIMATE_2021，Rural_Urban_Continuum_Code_2023，Economic_typology_2015)

# Rename population columns for the join.
pop2 <- population %>%
  rename(CountyFIPS = FIPStxt) %>%
  mutate(CountyFIPS = str_pad(CountyFIPS, width = 5, side = "left", pad = "0"))  # Format CountyFIPS as a five-character string.

# Reshape pop2 to one row per county and year.
pop2_long <- pop2 %>%
  pivot_longer(cols = starts_with("POP_ESTIMATE"),
               names_to = "Year",
               names_prefix = "POP_ESTIMATE_",
               values_to = "population")

# Convert Year to numeric values.
pop2_long <- pop2_long %>%
  mutate(Year = as.numeric(Year))

# Left-join pop2_long to data.
merged_data <- data %>%
  left_join(pop2_long, by = c("CountyFIPS", "Year"))

# Inspect the joined data.
print(merged_data)





library(dplyr)

# Use merged_data as the other input to the join.
merged_data <- merged_data %>%
  left_join(population %>% select(FIPStxt, Rural_Urban_Continuum_Code_2023, Economic_typology_2015),
            by = c("CountyFIPS" = "FIPStxt"))


# Join merged_data with new_data.

# Store CountyFIPS as text.
new_data$CountyFIPS <- as.character(new_data$CountyFIPS)

# Pad county codes with leading zeros to five digits.
new_data$CountyFIPS <- sprintf("%05s", new_data$CountyFIPS)

# Join by CountyFIPS and Year.
merged_data <- merge(merged_data, new_data[, c("CountyFIPS", "Year", "Value")], 
                     by = c("CountyFIPS", "Year"), 
                     all.x = TRUE)

# Rename Value to PVR.
colnames(merged_data)[which(names(merged_data) == "Value")] <- "PVR"

# Estimate PVR for 2019.
data_2018 <- merged_data[merged_data$Year == 2018, ]
data_2020 <- merged_data[merged_data$Year == 2020, ]

# Match 2018 and 2020 records by CountyFIPS.
combined_data <- merge(data_2018[, c("CountyFIPS", "PVR")], 
                       data_2020[, c("CountyFIPS", "PVR")], 
                       by = "CountyFIPS", 
                       suffixes = c("_2018", "_2020"))

# Convert PVR to numeric values.
combined_data$PVR_2018 <- as.numeric(as.character(combined_data$PVR_2018))
combined_data$PVR_2020 <- as.numeric(as.character(combined_data$PVR_2020))

# Estimate PVR for 2019.
combined_data$PVR_2019 <- rowMeans(combined_data[, c("PVR_2018", "PVR_2020")], na.rm = TRUE)

# Create the 2019 records.
data_2019 <- data.frame(CountyFIPS = combined_data$CountyFIPS, 
                        Year = 2019, 
                        PVR = combined_data$PVR_2019)

# Combine the 2019 records with the original data.
merged_data <- rbind(merged_data, data_2019)

# Inspect the combined data.
head(merged_data)