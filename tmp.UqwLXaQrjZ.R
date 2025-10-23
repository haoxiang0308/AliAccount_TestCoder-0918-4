# R script to create a scatter plot and save it
# Generate sample data
set.seed(123)  # For reproducible results
x <- rnorm(100)
y <- 2 * x + rnorm(100, sd = 0.5)

# Create a scatter plot
plot(x, y, 
     main = "Scatter Plot", 
     xlab = "X Variable", 
     ylab = "Y Variable",
     pch = 19,  # Solid circles
     col = "blue")

# Add a trend line
abline(lm(y ~ x), col = "red", lwd = 2)

# Save the plot as a PNG file
png_filename <- "scatter_plot.png"
png(png_filename, width = 800, height = 600)
plot(x, y, 
     main = "Scatter Plot", 
     xlab = "X Variable", 
     ylab = "Y Variable",
     pch = 19,  # Solid circles
     col = "blue")
abline(lm(y ~ x), col = "red", lwd = 2)
dev.off()

cat("Scatter plot saved as:", png_filename, "\n")