# Julia script to create a matrix and perform transpose operation

# Create a sample matrix
A = [1 2 3; 4 5 6; 7 8 9]

println("Original Matrix A:")
display(A)

# Perform transpose operation
A_transpose = transpose(A)
# Alternative: A_transpose = A'

println("\nTransposed Matrix A':")
display(A_transpose)

# Create another example with a non-square matrix
B = [1 2 3 4; 5 6 7 8]

println("\nOriginal Matrix B:")
display(B)

B_transpose = B'

println("\nTransposed Matrix B':")
display(B_transpose)