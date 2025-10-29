# Julia script for basic array operations

# Function to calculate sum of array elements
function calculate_sum(arr)
    return sum(arr)
end

# Function to calculate mean of array elements
function calculate_mean(arr)
    return sum(arr) / length(arr)
end

# Function to calculate product of array elements
function calculate_product(arr)
    return prod(arr)
end

# Function to find maximum value in array
function find_maximum(arr)
    return maximum(arr)
end

# Function to find minimum value in array
function find_minimum(arr)
    return minimum(arr)
end

# Function to calculate standard deviation
function calculate_std(arr)
    n = length(arr)
    mean_val = calculate_mean(arr)
    variance = sum((x - mean_val)^2 for x in arr) / n
    return sqrt(variance)
end

# Example usage
println("Basic Array Operations in Julia")
println("="^30)

# Create a sample array
sample_array = [1, 5, 3, 9, 2, 8, 4, 7, 6]

println("Sample array: ", sample_array)
println("Sum: ", calculate_sum(sample_array))
println("Mean: ", calculate_mean(sample_array))
println("Product: ", calculate_product(sample_array))
println("Maximum: ", find_maximum(sample_array))
println("Minimum: ", find_minimum(sample_array))
println("Standard Deviation: ", round(calculate_std(sample_array), digits=2))

# Test with another array
test_array = [10, 20, 30, 40, 50]
println("\nTest array: ", test_array)
println("Sum: ", calculate_sum(test_array))
println("Mean: ", calculate_mean(test_array))
println("Maximum: ", find_maximum(test_array))
println("Minimum: ", find_minimum(test_array))