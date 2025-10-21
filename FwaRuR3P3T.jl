# Julia script to create a matrix and perform transpose operation

# Create a sample matrix
matrix = [1 2 3; 4 5 6; 7 8 9]

println("Original matrix:")
println(matrix)

# Perform transpose operation
transposed_matrix = transpose(matrix)

println("\nTransposed matrix:")
println(transposed_matrix)

# Create another example with a non-square matrix
matrix2 = [1 2 3 4; 5 6 7 8]

println("\nSecond original matrix (non-square):")
println(matrix2)

transposed_matrix2 = transpose(matrix2)

println("\nTransposed second matrix:")
println(transposed_matrix2)