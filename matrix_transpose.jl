# 创建一个3x3的矩阵
matrix = [1 2 3; 4 5 6; 7 8 9]

println("原始矩阵:")
display(matrix)

# 进行转置操作
transposed_matrix = transpose(matrix)

println("转置后的矩阵:")
display(transposed_matrix)

# 也可以使用 ' 做转置操作
transposed_matrix_alt = matrix'

println("使用 ' 运算符转置后的矩阵:")
display(transposed_matrix_alt)