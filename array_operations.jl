# Julia script for basic array operations
# This script demonstrates sum and mean operations on arrays

using Statistics

# Create a sample array
arr = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]

println("Original array: ", arr)

# Calculate the sum of the array
array_sum = sum(arr)
println("Sum of array elements: ", array_sum)

# Calculate the mean of the array
array_mean = mean(arr)
println("Mean of array elements: ", array_mean)

# Additional array operations
println("Length of array: ", length(arr))
println("Maximum value: ", maximum(arr))
println("Minimum value: ", minimum(arr))

# Create another array with random numbers
using Random
random_arr = rand(1:100, 10)  # 10 random integers between 1 and 100
println("\nRandom array: ", random_arr)
println("Sum of random array: ", sum(random_arr))
println("Mean of random array: ", mean(random_arr))

# Function to calculate sum and mean
function calculate_sum_and_mean(input_array)
    return sum(input_array), mean(input_array)
end

# Test the function
test_arr = [2.5, 4.7, 6.1, 8.9, 10.3]
s, m = calculate_sum_and_mean(test_arr)
println("\nFor array ", test_arr)
println("Sum: ", s)
println("Mean: ", m)