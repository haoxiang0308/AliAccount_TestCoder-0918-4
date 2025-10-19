# 创建示例数据
data <- data.frame(
  category = c("A", "B", "C", "D"),
  value = c(10, 15, 7, 12)
)

# 绘制柱状图
barplot(data$value, 
        names.arg = data$category,
        main = "示例柱状图",
        xlab = "类别",
        ylab = "数值",
        col = "lightblue",
        border = "black")

# 保存图形到文件
png("barplot.png", width = 800, height = 600)
barplot(data$value, 
        names.arg = data$category,
        main = "示例柱状图",
        xlab = "类别",
        ylab = "数值",
        col = "lightblue",
        border = "black")
dev.off()

print("柱状图已绘制并保存为 barplot.png")