#!/usr/bin/env python3
"""
NumPy Matrix Multiplication Script
This script demonstrates matrix multiplication using NumPy.
"""

import numpy as np

def main():
    print("NumPy Matrix Multiplication Example")
    print("=" * 40)
    
    # Create two random matrices
    matrix_a = np.array([[1, 2, 3],
                         [4, 5, 6]])
    
    matrix_b = np.array([[7, 8],
                         [9, 10],
                         [11, 12]])
    
    print("Matrix A:")
    print(matrix_a)
    print(f"Shape: {matrix_a.shape}")
    
    print("\nMatrix B:")
    print(matrix_b)
    print(f"Shape: {matrix_b.shape}")
    
    # Perform matrix multiplication
    result = np.dot(matrix_a, matrix_b)
    # Alternative: result = matrix_a @ matrix_b
    
    print("\nResult of A × B:")
    print(result)
    print(f"Shape: {result.shape}")
    
    # Additional example with random matrices
    print("\n" + "=" * 40)
    print("Random 3x3 Matrices Example:")
    
    rand_matrix1 = np.random.rand(3, 3)
    rand_matrix2 = np.random.rand(3, 3)
    
    print("Random Matrix 1:")
    print(rand_matrix1)
    
    print("\nRandom Matrix 2:")
    print(rand_matrix2)
    
    rand_result = np.dot(rand_matrix1, rand_matrix2)
    print("\nResult of multiplication:")
    print(rand_result)

if __name__ == "__main__":
    main()