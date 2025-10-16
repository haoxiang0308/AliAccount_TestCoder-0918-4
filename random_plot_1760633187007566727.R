# Скрипт R для построения диаграммы рассеяния и сохранения в файл

# Генерация случайных данных
set.seed(42)  # Для воспроизводимости
x <- rnorm(100)
y <- rnorm(100)

# Создание диаграммы рассеяния
plot(x, y, main="Диаграмма рассеяния", xlab="X", ylab="Y", pch=19)

# Сохранение диаграммы в файл PNG со случайным именем
output_filename <- paste0(tempfile(pattern = "scatter_plot_", tmpdir = getwd(), fileext = ".png"))
png(output_filename)
plot(x, y, main="Диаграмма рассеяния", xlab="X", ylab="Y", pch=19)
dev.off()

cat("Диаграмма рассеяния сохранена в файл:", output_filename, "\n")