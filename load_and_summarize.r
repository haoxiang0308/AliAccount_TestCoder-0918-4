# Load CSV file and print summary statistics

# Read the CSV file (replace 'data.csv' with your file path)
data <- read.csv("data.csv")

# Print summary statistics
print(summary(data))

# Optionally, you can also print structure of the data
print(str(data))