library(ggplot2)

# 绘制散点图并添加直线
ggplot(merged_data, aes(x = PM2.5, y = asthma_prevalence)) +
  geom_point() +  # 添加散点
  geom_smooth(method = "lm", se = FALSE, color = "red") +  # 添加线性回归线
  labs(title = "Scatter Plot of PM2.5 vs Asthma Prevalence",
       x = "PM2.5 (μg/m³)",
       y = "Asthma Prevalence (%)") +
  theme_minimal()




# simple linear regressioin
install.packages("ggplot2")
library(ggplot2)

data <- merged_data
# 拟合多元线性回归模型
model <- lm(asthma_prevalence ~ PM2.5, data = data)

# 查看模型摘要
summary(model)



# multiple regression
library(ggplot2)

# 假设你的数据已经加载到变量 data 中
data <- merged_data

# 检查 population.y 的数据类型
class(data$population.y)

# 移除逗号并转换为数值类型
data$population.y <- as.numeric(gsub(",", "", data$population.y))

# 引入交互项的模型
model_interaction <- lm(asthma_prevalence ~ PM2.5 + GDP * population.y, data = data)

# 查看模型摘要
summary(model_interaction)

# 检查多重共线性
install.packages("car")
library(car)
vif(model_interaction)


#gam
# 安装并加载mgcv包
install.packages("mgcv")
library(mgcv)

# 假设你的数据框名为data，包含变量AsthmaRate, PM2.5, GDP, Population, RuralUrbanCode
# 请确保数据已经加载并正确命名

# 拟合GAM模型，包含控制变量
gam_model <- gam(asthma_prevalence ~ s(PM2.5) + s(GDP) + s(population.y), data = data)

# 绘制GAM模型
plot(gam_model, pages = 1, scheme = 1, shade = TRUE, scale = 0)



#亚组
# 假设你的数据框名为merged_data，包含变量asthma_prevalence, PM2.5, GDP, population.y, Rural_Urban_Continuum_Code_2023
# 请确保数据已经加载并正确命名

# 检查 population.y 的数据类型
class(merged_data$population.y)

# 移除逗号并转换为数值类型
merged_data$population.y <- as.numeric(gsub(",", "", merged_data$population.y))

# 对整个数据集进行多元线性回归分析
lm_model_full <- lm(asthma_prevalence ~ PM2.5 + GDP * population.y + Rural_Urban_Continuum_Code_2023, data = merged_data)
summary(lm_model_full)

# 对Metro County进行多元线性回归分析
metro_data <- subset(merged_data, Rural_Urban_Continuum_Code_2023 %in% 1:3)
lm_model_metro <- lm(asthma_prevalence ~ PM2.5 + GDP * population.y, data = metro_data)
summary(lm_model_metro)

# 对Nonmetro County进行多元线性回归分析
nonmetro_data <- subset(merged_data, Rural_Urban_Continuum_Code_2023 %in% 4:9)
lm_model_nonmetro <- lm(asthma_prevalence ~ PM2.5 + GDP * population.y, data = nonmetro_data)
summary(lm_model_nonmetro)





# 混合效应
install.packages(tidyverse)
install.packages(lme4)
library(tidyverse)
library(lme4)

# 读取数据
data <- merged_data

# 查看数据
head(data)

# 拟合混合效应模型
mixed_model <- lmer(asthma_prevalence ~ PM2.5 + GDP + (1 | CountyFIPS) + (1 | Year), data = data)

# 查看模型结果
summary(mixed_model)

# 检查模型拟合
plot(mixed_model)


#残差
# 加载必要的包
library(tidyverse)
library(lme4)
library(nlme)

# 读取数据
data <- merged_data

# 查看数据
head(data)

# 拟合混合效应模型
mixed_model <- lmer(asthma_prevalence ~ PM2.5 + GDP + (1 | CountyFIPS) + (1 | Year), data = data)

# 查看模型结果
summary(mixed_model)

# 检查模型残差的自相关性
acf(residuals(mixed_model))
pacf(residuals(mixed_model))

#复杂混合效应
library(tidyverse)
library(lme4)
library(nlme)

# 读取数据
data <- merged_data

# 查看数据
head(data)

# 处理缺失值
data_clean <- data[complete.cases(data), ]

# 拟合包含自相关结构的模型
mixed_model_ar1 <- gls(asthma_prevalence ~ PM2.5 + GDP, 
                       data = data_clean, 
                       correlation = corAR1(form = ~ Year | CountyFIPS))

# 查看模型结果
summary(mixed_model_ar1)

# 检查模型拟合
plot(mixed_model_ar1)


#线性回归
library(dplyr)
library(ggplot2)
library(car)

# 假设你的数据已经加载到变量 data 中
data <- merged_data

# 移除逗号并转换为数值类型
data$population.y <- as.numeric(gsub(",", "", data$population.y))

# 按年份过滤数据
data_2018 <- data %>% filter(Year == 2018)
data_2019 <- data %>% filter(Year == 2019)
data_2020 <- data %>% filter(Year == 2020)

# 定义一个函数来拟合模型并输出摘要和 VIF
fit_model <- function(data_year) {
  model <- lm(asthma_prevalence ~ PM2.5 + GDP + PVR, data = data_year)  # 加入 PVR 变量
  print(summary(model))
  print(vif(model))
}

# 分别对2018、2019、2020年的数据拟合模型
cat("Model for 2018:\n")
fit_model(data_2018)

cat("Model for 2019:\n")
fit_model(data_2019)

cat("Model for 2020:\n")
fit_model(data_2020)

# 拟合包含 PVR 的回归模型（不包含 Year）
model_full <- lm(asthma_prevalence ~ PM2.5 + GDP + PVR, data = data)  # 加入 PVR 变量

# 查看模型摘要
summary(model_full)


# 检查时间变量的显著性
time_coef <- summary(model_time_trend)$coefficients["Year",]
print(time_coef)

# 绘制时间趋势图
ggplot(data, aes(x = Year, y = asthma_prevalence)) +
  geom_point() +
  geom_smooth(method = "lm") +
  labs(title = "Asthma Prevalence Over Time",
       y = "Asthma Prevalence")

  #多元线性回归
library(dplyr)
library(ggplot2)
library(car)

# 假设你的数据已经加载到变量 data 中
data <- merged_data



# 按年份过滤数据
data_2018 <- data %>% filter(Year == 2018)
data_2019 <- data %>% filter(Year == 2019)
data_2020 <- data %>% filter(Year == 2020)

# 定义一个函数来拟合模型并输出摘要和 VIF
fit_model <- function(data_year) {
  model <- lm(asthma_prevalence ~ PM2.5 + GDP + PVR + GDP:PVR, data = data_year)
  print(summary(model))
  print(vif(model))
}

# 分别对2018、2019、2020年的数据拟合模型
cat("Model for 2018:\n")
fit_model(data_2018)

cat("Model for 2019:\n")
fit_model(data_2019)

cat("Model for 2020:\n")
fit_model(data_2020)

# 拟合包含 PVR 和交互项的回归模型（不包含 Year）
model_full <- lm(asthma_prevalence ~ PM2.5 + GDP + PVR + GDP:PVR, data = data)

# 查看模型摘要
summary(model_full)


#亚组
# 确保population是数值类型
merged_data$population <- as.numeric(gsub(",", "", merged_data$population))

# 对整个数据集进行多元线性回归分析
lm_model_full <- lm(asthma_prevalence ~ PM2.5 + GDP + PVR + population+GDP:PVR , data = merged_data)
summary(lm_model_full)

# 对Metro County进行多元线性回归分析
metro_data <- subset(merged_data, Rural_Urban_Continuum_Code_2023 %in% 1:3)
lm_model_metro <- lm(asthma_prevalence ~ PM2.5 + GDP + PVR + population+GDP:PVR  , data = metro_data)
summary(lm_model_metro)

# 对Nonmetro County进行多元线性回归分析
nonmetro_data <- subset(merged_data, Rural_Urban_Continuum_Code_2023 %in% 4:9)
lm_model_nonmetro <- lm(asthma_prevalence ~ PM2.5 + GDP + PVR + population+GDP:PVR  , data = nonmetro_data)
summary(lm_model_nonmetro)

