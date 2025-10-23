% 测试线性方程组求解函数
clear all;
close all;
clc;

% 示例1: 二元线性方程组
% 2x + y = 3
% x - y = 0
fprintf('示例1: 求解二元线性方程组\n');
fprintf('2x + y = 3\n');
fprintf('x - y = 0\n');
A1 = [2, 1; 1, -1];
b1 = [3; 0];
x1 = solve_linear_system(A1, b1);

fprintf('\n-------------------\n');

% 示例2: 三元线性方程组
% 2x + 3y + z = 1
% x + y + z = 3
% 3x + y + 2z = 4
fprintf('示例2: 求解三元线性方程组\n');
fprintf('2x + 3y + z = 1\n');
fprintf('x + y + z = 3\n');
fprintf('3x + y + 2z = 4\n');
A2 = [2, 3, 1; 1, 1, 1; 3, 1, 2];
b2 = [1; 3; 4];
x2 = solve_linear_system(A2, b2);

fprintf('\n-------------------\n');

% 示例3: 奇异矩阵（无唯一解的情况）
fprintf('示例3: 尝试求解奇异矩阵（行数不等于列数）\n');
A3 = [1, 2, 3; 4, 5, 6];  % 2x3矩阵
b3 = [7; 8];              % 2x1向量
x3 = solve_linear_system(A3, b3);