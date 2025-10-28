#!/usr/bin/env ruby

# 定义一个数组
array = [1, 2, 3, 4, 5, 'hello', 'world', 10.5]

# 使用each块遍历数组并打印每个元素
puts "遍历数组并打印元素："
array.each do |element|
  puts element
end

# 另一种方式：使用块参数打印带索引的元素
puts "\n遍历数组并打印元素（带索引）："
array.each_with_index do |element, index|
  puts "索引 #{index}: #{element}"
end