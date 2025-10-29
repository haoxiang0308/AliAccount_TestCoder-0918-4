# Julia script for basic array operations

using Statistics

# Function to calculate sum of array elements
function calculate_sum(arr)
    return sum(arr)
end

# Function to calculate mean of array elements
function calculate_mean(arr)
    return mean(arr)
end

# Function to calculate maximum value in array
function find_max(arr)
    return maximum(arr)
end

# Function to calculate minimum value in array
function find_min(arr)
    return minimum(arr)
end

# Function to calculate standard deviation
function calculate_std(arr)
    return std(arr)
end

# Main execution
println("Basic Array Operations in Julia")

# Create a sample array
sample_array = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]
println("Sample array: ", sample_array)

# Perform operations
println("Sum: ", calculate_sum(sample_array))
println("Mean: ", calculate_mean(sample_array))
println("Max: ", find_max(sample_array))
println("Min: ", find_min(sample_array))
println("Standard Deviation: ", calculate_std(sample_array))

# Test with another array
another_array = [5.5, 2.3, 8.7, 1.2, 9.9]
println("\nAnother array: ", another_array)
println("Sum: ", calculate_sum(another_array))
println("Mean: ", calculate_mean(another_array))
println("Max: ", find_max(another_array))
println("Min: ", find_min(another_array))
println("Standard Deviation: ", calculate_std(another_array))