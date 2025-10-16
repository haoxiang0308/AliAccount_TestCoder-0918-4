# Load a CSV file and print summary statistics

# Read the CSV file (assuming it's named 'data.csv', but you can change this)
# For this script to work, you'll need to have a CSV file in your working directory
# or provide the full path to the file
data <- read.csv("data.csv")

# Print basic information about the dataset
cat("Dataset dimensions:", dim(data), "\n")
cat("Column names:", names(data), "\n\n")

# Print summary statistics
print(summary(data))

# Print structure of the dataset
cat("\nDataset structure:\n")
str(data)

# Print first few rows
cat("\nFirst 6 rows:\n")
print(head(data))