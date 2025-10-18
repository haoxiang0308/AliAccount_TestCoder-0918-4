#!/usr/bin/env ruby

# Array to iterate through
fruits = ["apple", "banana", "orange", "grape", "kiwi"]

puts "Using each block to iterate through array:"
fruits.each do |fruit|
  puts fruit
end

puts "\nUsing each block with index:"
fruits.each_with_index do |fruit, index|
  puts "#{index + 1}. #{fruit}"
end

puts "\nUsing map block to transform elements:"
capitalized_fruits = fruits.map { |fruit| fruit.capitalize }
puts capitalized_fruits.join(", ")

puts "\nUsing select block to filter elements:"
long_name_fruits = fruits.select { |fruit| fruit.length > 5 }
puts "Fruits with names longer than 5 characters: #{long_name_fruits.join(", ")}"