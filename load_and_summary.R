# Load CSV file and print summary statistics
# Read the CSV file (assuming it's named 'data.csv' in the current directory)
# You can change the file name/path as needed
data <- read.csv("data.csv")

# Print summary statistics
print("Summary Statistics:")
print(summary(data))

# Optional: Print the structure of the data
print("Data Structure:")
print(str(data))