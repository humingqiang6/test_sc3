#!/usr/bin/env ruby

# Define an array of sample elements
array = ['apple', 'banana', 'cherry', 'date', 'elderberry']

puts "Using each block to iterate through the array:"
array.each do |element|
  puts element
end

puts "\nUsing each block with index:"
array.each_with_index do |element, index|
  puts "#{index}: #{element}"
end

puts "\nUsing map block to transform elements:"
capitalized = array.map { |element| element.capitalize }
puts "Capitalized array: #{capitalized}"

puts "\nUsing select block to filter elements:"
long_names = array.select { |element| element.length > 5 }
puts "Elements with length > 5: #{long_names}"