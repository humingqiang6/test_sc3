# R语言绘制柱状图脚本

# 创建示例数据
categories <- c("A", "B", "C", "D", "E")
values <- c(23, 45, 56, 78, 32)

# 绘制柱状图
barplot(values, 
        names.arg = categories,
        main = "示例柱状图",
        xlab = "类别",
        ylab = "数值",
        col = "lightblue",
        border = "black")

# 也可以使用ggplot2包绘制更美观的柱状图
# 首先安装并加载ggplot2包（如果尚未安装）
if (!require(ggplot2)) {
  install.packages("ggplot2")
  library(ggplot2)
}

# 使用ggplot2创建数据框
df <- data.frame(
  category = categories,
  value = values
)

# 使用ggplot2绘制柱状图
p <- ggplot(df, aes(x = category, y = value)) +
  geom_bar(stat = "identity", fill = "steelblue", color = "black") +
  labs(title = "使用ggplot2绘制的柱状图",
       x = "类别",
       y = "数值") +
  theme_minimal()

# 显示图形
print(p)

# 将图形保存到文件
ggsave("barchart_output.png", plot = p, width = 8, height = 6)