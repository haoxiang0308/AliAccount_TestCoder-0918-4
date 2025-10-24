# R script to load a CSV file and print summary statistics

# Load the CSV file
# Note: You should replace "data.csv" with the path to your actual CSV file
data <- read.csv("data.csv")

# Print the structure of the data
str(data)

# Print summary statistics
summary(data)

# Print the first few rows
head(data)

# Print dimensions of the dataset
cat("Dataset dimensions:", dim(data), "\n")

# Print column names
cat("Column names:", names(data), "\n")