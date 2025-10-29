# R script to create a scatter plot and save it with a random filename

# Load required libraries
library(ggplot2)

# Generate sample data
set.seed(123)  # For reproducible random results
n <- 100
x <- rnorm(n, mean = 50, sd = 15)
y <- 2 * x + rnorm(n, mean = 0, sd = 10)  # Linear relationship with some noise
data <- data.frame(x = x, y = y)

# Create scatter plot
p <- ggplot(data, aes(x = x, y = y)) +
  geom_point(color = "blue", alpha = 0.6) +
  labs(title = "Scatter Plot", x = "X Variable", y = "Y Variable") +
  theme_minimal()

# Generate a random filename
random_name <- paste0("scatter_plot_", sample(1000:9999, 1), ".png")

# Save the plot
ggsave(random_name, plot = p, width = 8, height = 6, dpi = 300)

cat("Scatter plot saved as:", random_name, "\n")