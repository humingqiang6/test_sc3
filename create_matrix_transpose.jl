# Julia program to create matrix and perform transpose operation

# Create a matrix
A = [1 2 3; 4 5 6; 7 8 9]
println("Original Matrix:")
display(A)
println()

# Transpose the matrix
A_transpose = transpose(A)
println("Transposed Matrix:")
display(A_transpose)
println()

# Create a random filename
using Random
random_name = randstring(10)
filename = string(random_name, ".jl")

# Write the code to the file
code = """
# Julia program to create matrix and perform transpose operation

# Create a matrix
A = [1 2 3; 4 5 6; 7 8 9]
println("Original Matrix:")
display(A)
println()

# Transpose the matrix
A_transpose = transpose(A)
println("Transposed Matrix:")
display(A_transpose)
"""

write(filename, code)
println("Program saved to file: ", filename)