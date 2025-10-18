# R script to load a CSV file and print summary statistics

# Load the CSV file
# Replace 'data.csv' with the path to your CSV file
data <- read.csv("data.csv")

# Print the structure of the data
cat("Data Structure:\n")
str(data)

# Print summary statistics
cat("\nSummary Statistics:\n")
print(summary(data))

# Print dimensions of the dataset
cat("\nDataset Dimensions (rows, columns):\n")
print(dim(data))

# Print column names
cat("\nColumn Names:\n")
print(names(data))

# If there are numeric columns, print additional statistics
numeric_cols <- sapply(data, is.numeric)
if(any(numeric_cols)) {
  cat("\nAdditional Statistics for Numeric Columns:\n")
  numeric_data <- data[numeric_cols]
  print(sapply(numeric_data, mean, na.rm = TRUE))
  print(sapply(numeric_data, sd, na.rm = TRUE))
}