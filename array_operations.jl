# Julia script for basic array operations

# Define a sample array
arr = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]

println("Original array: ", arr)

# Calculate the sum of the array
sum_result = sum(arr)
println("Sum of array: ", sum_result)

# Calculate the mean of the array
mean_result = mean(arr)
println("Mean of array: ", mean_result)

# Additional array operations
println("Length of array: ", length(arr))
println("Maximum value: ", maximum(arr))
println("Minimum value: ", minimum(arr))
println("Sorted array: ", sort(arr))

# Create a 2D array and perform operations
matrix = [1 2 3; 4 5 6; 7 8 9]
println("2D Array (Matrix): ")
display(matrix)

println("Sum of 2D array: ", sum(matrix))
println("Mean of 2D array: ", mean(matrix))

# Using anonymous functions with arrays
squared = map(x -> x^2, arr)
println("Squared values: ", squared)

# Filter elements greater than 5
filtered = filter(x -> x > 5, arr)
println("Elements greater than 5: ", filtered)