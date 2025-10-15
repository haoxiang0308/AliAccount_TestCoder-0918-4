#!/usr/bin/env ruby

# Create an array of elements
array = [1, 2, 3, 4, 5, 'hello', 'world', 10, 20, 'ruby']

# Using a block to iterate through the array and print each element
puts "Iterating through the array using a block:"
array.each do |element|
  puts element
end

puts "\nUsing block with index:"
array.each_with_index do |element, index|
  puts "Index: #{index}, Element: #{element}"
end

puts "\nUsing block with curly braces syntax:"
array.each { |element| puts "Element: #{element}" }