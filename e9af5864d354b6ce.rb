#!/usr/bin/env ruby

# 创建一个示例数组
fruits = ['apple', 'banana', 'cherry', 'date', 'elderberry']

puts "使用each块遍历数组并打印元素："

# 使用each块遍历数组并打印每个元素
fruits.each do |fruit|
  puts fruit
end

puts "\n使用each_with_index块遍历数组并打印元素及其索引："

# 使用each_with_index块遍历数组并打印每个元素及其索引
fruits.each_with_index do |fruit, index|
  puts "#{index}: #{fruit}"
end

puts "\n使用select和each块筛选并打印特定元素："

# 使用select块筛选特定元素，然后用each打印
fruits.select { |fruit| fruit.length > 5 }.each do |fruit|
  puts "长名称水果: #{fruit}"
end

puts "\n使用map块转换数组（同时打印）："

# 使用map块转换数组元素（同时打印过程）
capitalized_fruits = fruits.map do |fruit|
  capitalized = fruit.capitalize
  puts "#{fruit} -> #{capitalized}"
  capitalized
end

puts "\n转换后的数组: #{capitalized_fruits}"