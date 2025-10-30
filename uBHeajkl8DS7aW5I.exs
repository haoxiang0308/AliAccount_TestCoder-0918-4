# Create a list in Elixir and perform filtering and mapping operations
# This code demonstrates common list operations in Elixir

# Create an initial list
numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15]

IO.puts("Original list:")
IO.inspect(numbers)

# Filter the list to get only even numbers
even_numbers = Enum.filter(numbers, fn x -> rem(x, 2) == 0 end)
IO.puts("\nFiltered list (even numbers only):")
IO.inspect(even_numbers)

# Map the list to square each number
squared_numbers = Enum.map(numbers, fn x -> x * x end)
IO.puts("\nMapped list (squared numbers):")
IO.inspect(squared_numbers)

# Chain operations: filter even numbers and then square them
even_squared = numbers 
              |> Enum.filter(&(rem(&1, 2) == 0)) 
              |> Enum.map(&(&1 * &1))
IO.puts("\nChained operations (filter even, then square):")
IO.inspect(even_squared)

# Filter numbers greater than 5 and then map to string representation
greater_than_five_as_strings = numbers
                              |> Enum.filter(&(&1 > 5))
                              |> Enum.map(&Integer.to_string/1)
IO.puts("\nFiltered numbers > 5 as strings:")
IO.inspect(greater_than_five_as_strings)

# Using Enum.reduce to calculate sum of the list
sum = Enum.reduce(numbers, 0, &+/2)
IO.puts("\nSum of all numbers in the original list:")
IO.puts(sum)