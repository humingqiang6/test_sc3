#!/usr/bin/env ruby

# Create an array of elements
elements = ['apple', 'banana', 'cherry', 'date', 'elderberry']

# Using each block to iterate through the array and print elements
puts "Using each block to iterate through the array:"
elements.each do |element|
  puts element
end

puts "\nUsing each_with_index block to iterate with index:"
elements.each_with_index do |element, index|
  puts "#{index}: #{element}"
end

puts "\nUsing map block to transform and print elements:"
capitalized = elements.map do |element|
  element.capitalize
end
puts capitalized

puts "\nUsing select block to filter and print elements:"
long_names = elements.select do |element|
  element.length > 5
end
puts long_names