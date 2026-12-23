

install.packages("tidyr")
library(tidyr)

merged_data <- full_join(data_asthma, data_PM2.5, by = c("CountyFIPS", "Year", "StateFIPS", "State", "County"))

# 重命名列
merged_data <- merged_data %>%
  rename(asthma_prevalence = Value.x, PM2.5 = Value.y)

# 删除包含 NA 值的行


# 安装并加载readr包
install.packages("readr")
library(readr)

# 假设你的数据框名为csv_data
write_csv(merged_data, "/Users/zhengjiahong/Desktop/asthma and pm2.5.csv")



# 安装并加载必要的包
install.packages("readr")
install.packages("dplyr")
install.packages("tidyr")

library(readr)
library(dplyr)

# 读取CSV文件并跳过第一行
wide_csv_data <- read_csv("/Users/zhengjiahong/Desktop/GDP.csv", skip = 1, col_names = c("County", "2018", "2019", "2020", "2021"))

# 查看读取的数据
head(wide_csv_data)

# 去除逗号并转换为数值类型
wide_csv_data <- wide_csv_data %>%
  mutate(`2018` = as.numeric(gsub(",", "", `2018`)),
         `2019` = as.numeric(gsub(",", "", `2019`)),
         `2020` = as.numeric(gsub(",", "", `2020`)),
         `2021` = as.numeric(gsub(",", "", `2021`)))

# 查看处理后的数据
head(wide_csv_data)
long_csv_data <- wide_csv_data %>%
  pivot_longer(cols = -County, names_to = "Year", values_to = "GDP") %>%
  mutate(Year = as.numeric(Year))

# 读取第二个CSV文件（长格式）
another_long_csv_data <- read_csv("asthma and pm2.5.csv")

merged_data <- right_join(GDP_long_csv_data, another_long_csv_data, by = c("County", "Year","State"))

# 保存合并后的数据到新的CSV文件
write_csv(merged_data, "merged_data.csv")


# 安装并加载必要的包
install.packages("ggplot2")
library(ggplot2)



# 绘制点图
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
# 假设你的数据框名为another_long_csv_data，包含County、Asthma_Prevalence和PM2.5列
# 绘制点图
ggplot(another_long_csv_data, aes(x = PM2.5, y = asthma_prevalence, color = County)) +
  geom_point(alpha = 0.7) +
  labs(title = "Asthma Prevalence vs PM2.5 by County",
       x = "PM2.5 Concentration",
       y = "Asthma Prevalence") +
  scale_y_continuous(breaks = seq(6.7, 15.9, by = 0.1), limits = c(6.7, 15.9), labels = scales::percent_format(scale = 1)) +
  theme_minimal() +
  theme(legend.position = "none")


