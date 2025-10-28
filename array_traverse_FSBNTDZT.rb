#!/usr/bin/env ruby

# 定义一个数组
array = ['apple', 'banana', 'cherry', 'date', 1, 2, 3, 4]

# 使用each块遍历数组并打印每个元素
puts "遍历数组并打印元素："
array.each do |element|
  puts element
end

# 使用select和块来筛选特定元素
puts "\n只打印字符串元素："
string_elements = array.select { |element| element.is_a?(String) }
string_elements.each { |element| puts element }

# 使用map和块来转换元素
puts "\n将所有元素转换为字符串并大写（如果是字符串）："
array.map do |element|
  if element.is_a?(String)
    puts element.upcase
  else
    puts element.to_s
  end
end