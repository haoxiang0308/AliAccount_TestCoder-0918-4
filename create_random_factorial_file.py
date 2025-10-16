import random
import string
import os


def generate_random_filename():
    """Generate a random Python filename."""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"


def factorial(n):
    """
    Calculate the factorial of a number.
    
    Args:
        n (int): A non-negative integer
    
    Returns:
        int: The factorial of n
    
    Raises:
        ValueError: If n is negative
    """
    if n < 0:
        raise ValueError("Factorial is not defined for negative numbers")
    if n == 0 or n == 1:
        return 1
    result = 1
    for i in range(2, n + 1):
        result *= i
    return result


def create_random_factorial_file():
    """Create a randomly named Python file containing the factorial function."""
    random_filename = generate_random_filename()
    
    factorial_code = '''def factorial(n):
    """
    Calculate the factorial of a number.
    
    Args:
        n (int): A non-negative integer
    
    Returns:
        int: The factorial of n
    
    Raises:
        ValueError: If n is negative
    """
    if n < 0:
        raise ValueError("Factorial is not defined for negative numbers")
    if n == 0 or n == 1:
        return 1
    result = 1
    for i in range(2, n + 1):
        result *= i
    return result


# Example usage
if __name__ == "__main__":
    print(f"Factorial of 5 is: {factorial(5)}")
    print(f"Factorial of 0 is: {factorial(0)}")
    print(f"Factorial of 10 is: {factorial(10)}")
'''
    
    with open(random_filename, 'w') as file:
        file.write(factorial_code)
    
    print(f"Factorial function saved to: {random_filename}")
    return random_filename


if __name__ == "__main__":
    create_random_factorial_file()