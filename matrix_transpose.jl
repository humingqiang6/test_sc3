# Julia程序：创建矩阵并进行转置操作

println("创建一个3x3矩阵...")

# 创建一个3x3的矩阵
matrix = [1 2 3;
          4 5 6;
          7 8 9]

println("原始矩阵:")
display(matrix)

# 执行转置操作
transposed_matrix = transpose(matrix)

println("\n转置后的矩阵:")
display(transposed_matrix)

# 也可以使用 ' 运算符进行转置
transposed_matrix2 = matrix'

println("\n使用 ' 运算符转置的矩阵:")
display(transposed_matrix2)

# 创建一个随机矩阵并转置
println("\n创建一个随机矩阵...")
random_matrix = rand(1:10, 4, 3)  # 生成4x3的随机整数矩阵
println("随机矩阵:")
display(random_matrix)

random_transposed = random_matrix'
println("\n转置后的随机矩阵:")
display(random_transposed)

println("\n矩阵转置操作完成！")