# 导入必要的库
library(dplyr)
library(stringr)

# 假设你的第一个CSV文件名为 data.csv，第二个CSV文件名为 POP2csv.csv
data <- merged_data
population <- read.csv("/Users/zhengjiahong/Desktop/POP2csv.csv", skip = 4)  # 跳过前4行

# 选择需要的列
population <- population %>%
  select(FIPStxt, POP_ESTIMATE_2020, POP_ESTIMATE_2021，Rural_Urban_Continuum_Code_2023，Economic_typology_2015)

# 根据实际列名重命名 population 中的列以便于合并
pop2 <- population %>%
  rename(CountyFIPS = FIPStxt) %>%
  mutate(CountyFIPS = str_pad(CountyFIPS, width = 5, side = "left", pad = "0"))  # 将 CountyFIPS 转换为五位数的字符类型

# 将 pop2 中的数据转换为长格式，以便于合并
pop2_long <- pop2 %>%
  pivot_longer(cols = starts_with("POP_ESTIMATE"),
               names_to = "Year",
               names_prefix = "POP_ESTIMATE_",
               values_to = "population")

# 将 Year 列转换为数值类型
pop2_long <- pop2_long %>%
  mutate(Year = as.numeric(Year))

# 使用 left_join 将 pop2_long 合并到 data 中
merged_data <- data %>%
  left_join(pop2_long, by = c("CountyFIPS", "Year"))

# 查看合并后的数据
print(merged_data)





library(dplyr)

# 假设 merged_data 是你要合并的另一个数据框
merged_data <- merged_data %>%
  left_join(population %>% select(FIPStxt, Rural_Urban_Continuum_Code_2023, Economic_typology_2015),
            by = c("CountyFIPS" = "FIPStxt"))


# 假设你的数据框为 merged_data 和新数据框为 new_data

# 确保 CountyFIPS 列是字符型
new_data$CountyFIPS <- as.character(new_data$CountyFIPS)

# 填充前导零，使 CountyFIPS 列为五位数
new_data$CountyFIPS <- sprintf("%05s", new_data$CountyFIPS)

# 合并数据框，使用 CountyFIPS 和 Year 作为关键字
merged_data <- merge(merged_data, new_data[, c("CountyFIPS", "Year", "Value")], 
                     by = c("CountyFIPS", "Year"), 
                     all.x = TRUE)

# 重命名 Value 列为 PVR
colnames(merged_data)[which(names(merged_data) == "Value")] <- "PVR"

# 计算2019年的 PVR 值
data_2018 <- merged_data[merged_data$Year == 2018, ]
data_2020 <- merged_data[merged_data$Year == 2020, ]

# 合并2018年和2020年的数据，按 CountyFIPS 匹配
combined_data <- merge(data_2018[, c("CountyFIPS", "PVR")], 
                       data_2020[, c("CountyFIPS", "PVR")], 
                       by = "CountyFIPS", 
                       suffixes = c("_2018", "_2020"))

# 确保 PVR 列是数值型
combined_data$PVR_2018 <- as.numeric(as.character(combined_data$PVR_2018))
combined_data$PVR_2020 <- as.numeric(as.character(combined_data$PVR_2020))

# 计算2019年的 PVR 值
combined_data$PVR_2019 <- rowMeans(combined_data[, c("PVR_2018", "PVR_2020")], na.rm = TRUE)

# 创建一个新的数据框来存储2019年的数据
data_2019 <- data.frame(CountyFIPS = combined_data$CountyFIPS, 
                        Year = 2019, 
                        PVR = combined_data$PVR_2019)

# 将2019年的数据合并回原始数据框
merged_data <- rbind(merged_data, data_2019)

# 查看合并后的数据框
head(merged_data)