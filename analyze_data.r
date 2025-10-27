# R script to load CSV file and print summary statistics

# Load the CSV file
# Note: Replace 'data.csv' with the actual path to your CSV file
data <- read.csv("data.csv")

# Print basic summary statistics
print("Summary Statistics:")
print(summary(data))

# Print structure of the data
print("Data Structure:")
print(str(data))

# Print first few rows
print("First 6 rows:")
print(head(data))

# Print dimensions of the dataset
print(paste("Dataset dimensions:", nrow(data), "rows and", ncol(data), "columns"))

# If the dataset has numeric columns, calculate additional statistics
numeric_cols <- sapply(data, is.numeric)
if(any(numeric_cols)) {
  print("Additional statistics for numeric columns:")
  numeric_data <- data[, numeric_cols, drop=FALSE]
  print(sapply(numeric_data, mean, na.rm=TRUE))
  print(sapply(numeric_data, sd, na.rm=TRUE))
}