% 示例：使用solve_linear_system函数求解线性方程组

% 示例1：普通线性方程组
% 2x + 3y = 7
% 4x + y = 9
A1 = [2, 3; 4, 1];
b1 = [7; 9];
fprintf('示例1 - 普通线性方程组:\n');
fprintf('方程组:\n');
fprintf('2x + 3y = 7\n');
fprintf('4x + y = 9\n');
sol1 = solve_linear_system(A1, b1);
fprintf('解: x = %.2f, y = %.2f\n\n', sol1(1), sol1(2));

% 示例2：三元线性方程组
% x + 2y + 3z = 14
% 2x + y + z = 8
% 3x + y + 2z = 12
A2 = [1, 2, 3; 2, 1, 1; 3, 1, 2];
b2 = [14; 8; 12];
fprintf('示例2 - 三元线性方程组:\n');
fprintf('方程组:\n');
fprintf('x + 2y + 3z = 14\n');
fprintf('2x + y + z = 8\n');
fprintf('3x + y + 2z = 12\n');
sol2 = solve_linear_system(A2, b2);
fprintf('解: x = %.2f, y = %.2f, z = %.2f\n\n', sol2(1), sol2(2), sol2(3));

% 示例3：超定系统（方程数多于未知数）
A3 = [1, 1; 1, 2; 1, 3; 1, 4];
b3 = [2; 3; 5; 4];
fprintf('示例3 - 超定系统:\n');
sol3 = solve_linear_system(A3, b3);
fprintf('最小二乘解: x = %.2f, y = %.2f\n\n', sol3(1), sol3(2));