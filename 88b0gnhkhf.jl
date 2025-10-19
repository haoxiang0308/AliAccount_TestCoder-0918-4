# Julia script to create a matrix and perform transpose operation

# Create a sample matrix
A = [1 2 3; 4 5 6; 7 8 9]

println("Original Matrix A:")
display(A)

# Perform transpose operation
At = transpose(A)

println("\nTransposed Matrix A^T:")
display(At)

# Another example with a different matrix
B = [1 2 3 4; 5 6 7 8]

println("\nOriginal Matrix B:")
display(B)

Bt = B'  # Alternative syntax for transpose in Julia

println("\nTransposed Matrix B^T:")
display(Bt)

# Verify that (A^T)^T = A
println("\nVerifying (A^T)^T = A:")
At_transposed = transpose(At)
display(At_transposed)
println("Are they equal? ", A == At_transposed)