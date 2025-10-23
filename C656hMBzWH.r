# Load CSV file and print summary statistics
# Read the CSV file (assuming it's named 'data.csv' in the current directory)
# You can change the file name as needed

# Load the data
data <- read.csv("data.csv")

# Print the first few rows
print("First 6 rows of the dataset:")
print(head(data))

# Print summary statistics
print("Summary statistics:")
print(summary(data))

# Print structure of the dataset
print("Structure of the dataset:")
print(str(data))

# Print dimensions of the dataset
print(paste("Dataset dimensions:", dim(data)[1], "rows and", dim(data)[2], "columns"))