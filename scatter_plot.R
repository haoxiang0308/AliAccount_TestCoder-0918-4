# R script to create a scatter plot and save it with a random filename

# Generate some sample data
set.seed(42)  # For reproducible results
x <- rnorm(100, mean = 50, sd = 15)
y <- 2 * x + rnorm(100, mean = 0, sd = 10)  # Linear relationship with some noise

# Create a random filename
random_name <- paste0("scatter_plot_", sample(1000:9999, 1), ".png")

# Create the scatter plot
png(random_name, width = 800, height = 600)  # Create a PNG file with the random name
plot(x, y, 
     main = "Scatter Plot of X vs Y", 
     xlab = "X Values", 
     ylab = "Y Values", 
     pch = 19,  # Solid circles
     col = rgb(0.2, 0.4, 0.8, 0.6),  # Semi-transparent blue color
     cex = 1.2)  # Point size

# Add a trend line
abline(lm(y ~ x), col = "red", lwd = 2)

# Close the graphics device to save the file
dev.off()

# Print the name of the saved file
cat("Scatter plot saved as:", random_name, "\n")