import random
import string
import os

def factorial(n):
    """
    Calculate the factorial of a number.
    
    Args:
        n (int): A non-negative integer
    
    Returns:
        int: The factorial of n
    
    Raises:
        ValueError: If n is negative
        TypeError: If n is not an integer
    """
    if not isinstance(n, int):
        raise TypeError("Input must be an integer")
    
    if n < 0:
        raise ValueError("Factorial is not defined for negative numbers")
    
    if n == 0 or n == 1:
        return 1
    
    result = 1
    for i in range(2, n + 1):
        result *= i
    
    return result


def save_function_to_random_file():
    """
    Saves the factorial function to a randomly named Python file.
    
    Returns:
        str: The name of the randomly generated file
    """
    # Generate a random filename
    random_name = ''.join(random.choices(string.ascii_letters + string.digits, k=12)) + '.py'
    
    # Get the function code as a string
    function_code = '''def factorial(n):
    """
    Calculate the factorial of a number.
    
    Args:
        n (int): A non-negative integer
    
    Returns:
        int: The factorial of n
    
    Raises:
        ValueError: If n is negative
        TypeError: If n is not an integer
    """
    if not isinstance(n, int):
        raise TypeError("Input must be an integer")
    
    if n < 0:
        raise ValueError("Factorial is not defined for negative numbers")
    
    if n == 0 or n == 1:
        return 1
    
    result = 1
    for i in range(2, n + 1):
        result *= i
    
    return result'''
    
    # Write the function code to the randomly named file
    with open(random_name, 'w') as file:
        file.write(function_code)
    
    return random_name


# Example usage
if __name__ == "__main__":
    print(f"Factorial of 5 is: {factorial(5)}")
    print(f"Factorial of 0 is: {factorial(0)}")
    print(f"Factorial of 10 is: {factorial(10)}")
    
    # Save the factorial function to a randomly named file
    random_file_name = save_function_to_random_file()
    print(f"Factorial function saved to randomly named file: {random_file_name}")