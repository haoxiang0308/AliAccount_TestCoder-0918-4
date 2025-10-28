# R script to load a CSV file and print summary statistics

# Load the CSV file
# Note: Replace 'your_file.csv' with the actual path to your CSV file
data <- read.csv("your_file.csv")

# Print the structure of the data
print("Data Structure:")
str(data)

# Print summary statistics
print("Summary Statistics:")
summary_stats <- summary(data)
print(summary_stats)

# Print dimensions of the dataset
print(paste("Dataset dimensions:", dim(data)[1], "rows and", dim(data)[2], "columns"))

# Print column names
print("Column names:")
print(names(data))

# If numeric columns exist, calculate additional statistics
numeric_cols <- sapply(data, is.numeric)
if(any(numeric_cols)) {
  print("Additional statistics for numeric columns:")
  numeric_data <- data[, numeric_cols]
  print(paste("Mean values:", paste(round(sapply(numeric_data, mean, na.rm=TRUE), 2), collapse=", ")))
  print(paste("Standard deviations:", paste(round(sapply(numeric_data, sd, na.rm=TRUE), 2), collapse=", ")))
}