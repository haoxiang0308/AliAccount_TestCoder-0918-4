function [x, info] = solve_linear_system(A, b)
% SOLVE_LINEAR_SYSTEM 求解线性方程组 Ax = b
% 
% 输入:
%   A - 系数矩阵 (n x n)
%   b - 常数向量 (n x 1)
%
% 输出:
%   x - 解向量，如果方程组有唯一解
%   info - 结构体，包含解的信息
%     .status - 解的状态 ('unique', 'infinite', 'no_solution', 'error')
%     .message - 解的描述信息
%     .residual - 残差 norm(A*x - b)

    % 初始化返回值
    x = [];
    info.status = 'error';
    info.message = '';
    info.residual = NaN;
    
    % 检查输入参数
    if nargin ~= 2
        info.message = '需要两个输入参数: A 和 b';
        return;
    end
    
    % 检查矩阵维度
    [m, n] = size(A);
    if length(b) ~= m
        info.message = '矩阵A的行数必须等于向量b的长度';
        return;
    end
    
    % 检查是否为方阵
    if m ~= n
        % 尝试使用最小二乘法求解
        x = A \ b;
        info.status = 'least_squares';
        info.message = '系数矩阵不是方阵，使用最小二乘法求解';
        info.residual = norm(A*x - b);
        return;
    end
    
    % 计算矩阵的秩
    rankA = rank(A);
    
    % 如果系数矩阵是方阵
    if rankA < n
        % 矩阵奇异，检查增广矩阵的秩
        Ab = [A, b];
        rankAb = rank(Ab);
        
        if rankAb == rankA
            info.status = 'infinite';
            info.message = '方程组有无穷多解';
        else
            info.status = 'no_solution';
            info.message = '方程组无解';
        end
        return;
    end
    
    % 矩阵可逆，求解线性方程组
    try
        x = A \ b;  % 使用MATLAB内置的左除运算符求解
        info.status = 'unique';
        info.message = '方程组有唯一解';
        info.residual = norm(A*x - b);
    catch ME
        info.message = ['求解过程中出现错误: ', ME.message];
    end
end

% 示例用法
function example_usage()
    fprintf('=== 线性方程组求解示例 ===\n');
    
    % 示例1: 唯一解
    fprintf('\n示例1 - 唯一解:\n');
    A1 = [2, 1, 1; 
          1, 3, 2; 
          1, 0, 0];
    b1 = [4; 5; 1];
    [x1, info1] = solve_linear_system(A1, b1);
    fprintf('A = \n'); disp(A1);
    fprintf('b = \n'); disp(b1);
    fprintf('解 x = \n'); disp(x1);
    fprintf('状态: %s\n', info1.status);
    fprintf('消息: %s\n', info1.message);
    fprintf('残差: %.2e\n', info1.residual);
    
    % 示例2: 奇异矩阵（无解）
    fprintf('\n示例2 - 无解:\n');
    A2 = [1, 2; 
          2, 4];
    b2 = [1; 3];
    [x2, info2] = solve_linear_system(A2, b2);
    fprintf('A = \n'); disp(A2);
    fprintf('b = \n'); disp(b2);
    fprintf('状态: %s\n', info2.status);
    fprintf('消息: %s\n', info2.message);
    
    % 示例3: 奇异矩阵（无穷解）
    fprintf('\n示例3 - 无穷解:\n');
    A3 = [1, 2; 
          2, 4];
    b3 = [1; 2];
    [x3, info3] = solve_linear_system(A3, b3);
    fprintf('A = \n'); disp(A3);
    fprintf('b = \n'); disp(b3);
    fprintf('状态: %s\n', info3.status);
    fprintf('消息: %s\n', info3.message);
end