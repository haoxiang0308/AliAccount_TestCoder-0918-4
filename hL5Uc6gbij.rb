#!/usr/bin/env ruby

# Array to iterate through
numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]

puts "Using each block to iterate through array and print elements:"
numbers.each do |num|
  puts num
end

puts "\nUsing each block to print elements with their squares:"
numbers.each { |num| puts "#{num} squared is #{num ** 2}" }

puts "\nUsing select block to filter even numbers:"
even_numbers = numbers.select { |num| num.even? }
puts "Even numbers: #{even_numbers.join(", ")}"

puts "\nUsing map block to transform elements:"
squared_numbers = numbers.map { |num| num ** 2 }
puts "Squared numbers: #{squared_numbers.join(", ")}"