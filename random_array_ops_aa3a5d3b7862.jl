# Julia script for basic array operations

# Function to calculate sum of an array
function calculate_sum(arr)
    return sum(arr)
end

# Function to calculate mean of an array
function calculate_mean(arr)
    return mean(arr)
end

# Function to calculate other basic statistics
function calculate_min(arr)
    return minimum(arr)
end

function calculate_max(arr)
    return maximum(arr)
end

function calculate_std(arr)
    return std(arr)
end

# Example usage
println("Basic Array Operations in Julia")
println("=================================")

# Create a sample array
sample_array = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]

println("Sample array: ", sample_array)

# Perform operations
println("Sum: ", calculate_sum(sample_array))
println("Mean: ", calculate_mean(sample_array))
println("Minimum: ", calculate_min(sample_array))
println("Maximum: ", calculate_max(sample_array))

# Import Statistics module for std function
using Statistics

println("Standard deviation: ", calculate_std(sample_array))

# Test with another array
println("\nTesting with another array:")
another_array = [10, 20, 30, 40, 50]
println("Another array: ", another_array)
println("Sum: ", calculate_sum(another_array))
println("Mean: ", calculate_mean(another_array))
println("Standard deviation: ", calculate_std(another_array))