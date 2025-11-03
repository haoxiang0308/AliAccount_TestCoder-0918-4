% 示例：使用 solve_linear_system 函数求解线性方程组
%
% 示例1: 二元线性方程组
% 2x + y = 3
% x - y = 0
%
% 对应的矩阵形式为:
% A = [2, 1; 1, -1]
% b = [3; 0]

% 定义系数矩阵A和常数向量b
A1 = [2, 1; 1, -1];
b1 = [3; 0];

% 求解方程组
fprintf('示例1: 求解方程组\n');
fprintf('2x + y = 3\n');
fprintf('x - y = 0\n');
x1 = solve_linear_system(A1, b1);
fprintf('解为: x = %.2f, y = %.2f\n\n', x1(1), x1(2));

% 示例2: 三元线性方程组
% 3x + 2y + z = 1
% 2x + 4y + 3z = 2
% x + 6y + 5z = 3
A2 = [3, 2, 1; 2, 4, 3; 1, 6, 5];
b2 = [1; 2; 3];

fprintf('示例2: 求解三元线性方程组\n');
fprintf('3x + 2y + z = 1\n');
fprintf('2x + 4y + 3z = 2\n');
fprintf('x + 6y + 5z = 3\n');
x2 = solve_linear_system(A2, b2);
fprintf('解为: x = %.2f, y = %.2f, z = %.2f\n\n', x2(1), x2(2), x2(3));

% 验证解的正确性
fprintf('验证示例1的解:\n');
result1 = A1 * x1;
fprintf('Ax = [%.2f; %.2f], b = [%.2f; %.2f]\n', result1(1), result1(2), b1(1), b1(2));
fprintf('残差 = %.2e\n\n', norm(result1 - b1));

fprintf('验证示例2的解:\n');
result2 = A2 * x2;
fprintf('Ax = [%.2f; %.2f; %.2f], b = [%.2f; %.2f; %.2f]\n', ...
    result2(1), result2(2), result2(3), b2(1), b2(2), b2(3));
fprintf('残差 = %.2e\n', norm(result2 - b2));