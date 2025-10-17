#!/usr/bin/env ruby

# Define an array of elements
array = ['apple', 'banana', 'cherry', 'date', 'elderberry']

puts "Iterating through array using a block:"
# Using each block to iterate through the array and print elements
array.each do |element|
  puts element
end

puts "\nUsing a different block approach with index:"
# Using each_with_index to show another example of blocks
array.each_with_index do |element, index|
  puts "#{index + 1}: #{element}"
end