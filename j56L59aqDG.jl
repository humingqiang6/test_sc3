# 创建一个3x3的矩阵
matrix = [1 2 3; 4 5 6; 7 8 9]

println("原始矩阵:")
println(matrix)

# 进行转置操作
transposed_matrix = transpose(matrix)

println("\n转置后的矩阵:")
println(transposed_matrix)

# 也可以使用 ' 来进行转置操作（Julia中的语法糖）
transposed_matrix2 = matrix'

println("\n使用 ' 语法进行转置:")
println(transposed_matrix2)

# 创建一个随机矩阵并转置
random_matrix = rand(3, 4)
println("\n随机矩阵:")
println(random_matrix)

println("\n随机矩阵的转置:")
println(transpose(random_matrix))