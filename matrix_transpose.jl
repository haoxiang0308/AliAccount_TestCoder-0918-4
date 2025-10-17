# Create a 3x3 matrix
matrix = [1 2 3; 4 5 6; 7 8 9]

println("Original matrix:")
display(matrix)

# Transpose the matrix
transposed_matrix = transpose(matrix)

println("\nTransposed matrix:")
display(transposed_matrix)

# Alternative syntax for transpose
transposed_matrix_alt = matrix'

println("\nTransposed matrix using ' operator:")
display(transposed_matrix_alt)