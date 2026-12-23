# 安装和加载必要的包
install.packages("tidyverse")
library(tidyverse)


data <- another_long_csv_data


# 进行线性回归分析
model <- lm(asthma_prevalence ~ PM2.5, data =data)

# 查看回归结果
summary(model)

# 可视化结果
library(ggplot2)
ggplot(data, aes(x = PM2.5, y = asthma_prevalence)) +
  geom_point() +
  geom_smooth(method = "lm") +
  labs(title = "Linear Regression of Asthma Prevalence vs PM2.5",
       x = "PM2.5",
       y = "Asthma Prevalence")

