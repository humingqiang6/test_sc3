# 创建一个矩阵
A = [1 2 3; 4 5 6; 7 8 9]

println("原始矩阵 A:")
display(A)

# 进行转置操作
A_transpose = transpose(A)

println("\n转置后的矩阵 A^T:")
display(A_transpose)

# 创建另一个示例矩阵
B = [1 2; 3 4; 5 6]

println("\n原始矩阵 B:")
display(B)

# 对矩阵B进行转置
B_transpose = B'

println("\n转置后的矩阵 B^T (使用 ' 符号):")
display(B_transpose)

# 验证转置的性质：(A^T)^T = A
println("\n验证 (A^T)^T = A:")
double_transpose = transpose(A_transpose)
display(double_transpose)
println("是否相等: ", A == double_transpose)