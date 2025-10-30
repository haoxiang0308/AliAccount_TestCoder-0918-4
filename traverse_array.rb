#!/usr/bin/env ruby

# 定义一个数组
array = [1, 2, 3, 4, 5, 'hello', 'world', 10.5]

# 使用each块遍历数组并打印每个元素
puts "使用each块遍历数组："
array.each do |element|
  puts element
end

puts "\n使用另一种语法遍历数组："
# 也可以使用花括号语法
array.each { |element| puts "元素: #{element}" }

puts "\n使用map块转换数组（同时打印）："
doubled = array.select { |element| element.is_a?(Numeric) }.map do |element|
  result = element * 2
  puts "#{element} 变成 #{result}"
  result
end

puts "\n原始数组: #{array}"
puts "数字元素的两倍: #{doubled}"