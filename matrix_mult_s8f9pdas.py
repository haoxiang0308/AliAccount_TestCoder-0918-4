import numpy as np

def matrix_multiplication():
    """
    Demonstrates matrix multiplication using NumPy
    """
    print("Matrix Multiplication using NumPy")
    print("=" * 35)
    
    # Create two random matrices
    matrix_a = np.random.randint(1, 10, size=(3, 3))
    matrix_b = np.random.randint(1, 10, size=(3, 3))
    
    print("Matrix A:")
    print(matrix_a)
    print("\nMatrix B:")
    print(matrix_b)
    
    # Perform matrix multiplication
    result = np.dot(matrix_a, matrix_b)
    # Alternative: result = matrix_a @ matrix_b
    
    print("\nResult of A × B:")
    print(result)
    
    # Verify with another example of specific matrices
    print("\n" + "=" * 35)
    print("Verification with specific matrices:")
    
    # Define specific matrices
    A = np.array([[1, 2, 3],
                  [4, 5, 6]])
    
    B = np.array([[7, 8],
                  [9, 10],
                  [11, 12]])
    
    print("Matrix A (2x3):")
    print(A)
    print("\nMatrix B (3x2):")
    print(B)
    
    result_ab = np.dot(A, B)
    print("\nResult of A × B (2x2):")
    print(result_ab)
    
    return result, result_ab

if __name__ == "__main__":
    matrix_multiplication()