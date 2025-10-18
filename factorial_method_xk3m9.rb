# Method to calculate factorial of a number
def factorial(n)
  if n <= 1
    1
  else
    n * factorial(n - 1)
  end
end

# Example usage (commented out since we can't run Ruby)
# puts factorial(5)  # Output: 120
# puts factorial(0)  # Output: 1
# puts factorial(1)  # Output: 1