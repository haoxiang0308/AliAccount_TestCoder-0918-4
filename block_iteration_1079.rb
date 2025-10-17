#!/usr/bin/env ruby

# Define an array of elements
array = ['apple', 'banana', 'cherry', 'date', 'elderberry']

# Using each block to iterate through the array and print each element
puts "Using 'each' block to iterate through array:"
array.each do |element|
  puts element
end

puts "\nUsing 'each' block with curly braces:"
array.each { |element| puts element }

puts "\nUsing 'each_with_index' block:"
array.each_with_index do |element, index|
  puts "#{index + 1}: #{element}"
end