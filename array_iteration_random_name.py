#!/usr/bin/env python3

# Create an array of elements
elements = ['apple', 'banana', 'cherry', 'date', 'elderberry']

# Using a simple for loop (equivalent to Ruby's each block)
print("Using for loop to iterate through the array:")
for element in elements:
    print(element)

print("\nUsing enumerate to iterate with index (equivalent to Ruby's each_with_index):")
for index, element in enumerate(elements):
    print(f"{index}: {element}")

print("\nUsing map function with lambda to transform elements:")
capitalized = list(map(lambda x: x.capitalize(), elements))
print(capitalized)

print("\nUsing filter function with lambda to filter elements:")
long_names = list(filter(lambda x: len(x) > 5, elements))
print(long_names)

# Using a custom function that accepts another function (block-like behavior)
def iterate_with_block(arr, block_func):
    for item in arr:
        block_func(item)

print("\nUsing custom function with block-like behavior:")
iterate_with_block(elements, lambda x: print(f"Item: {x}"))