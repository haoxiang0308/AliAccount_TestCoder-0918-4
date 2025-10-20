function solution = solve_linear_system(A, b)
% SOLVE_LINEAR_SYSTEM 求解线性方程组 Ax = b
% 输入:
%   A - 系数矩阵
%   b - 常数向量
% 输出:
%   solution - 方程组的解向量

    % 检查矩阵维度是否匹配
    [m, n] = size(A);
    if m ~= length(b)
        error('系数矩阵A的行数必须与常数向量b的长度相同');
    end
    
    % 检查矩阵是否为方阵（对于唯一解的情况）
    if m == n
        % 检查矩阵是否奇异
        if rcond(A) < eps
            warning('系数矩阵接近奇异，解可能不准确');
            solution = A \ b;  % 使用最小二乘解
        else
            solution = A \ b;  % 使用MATLAB内置求解器
        end
    elseif m > n
        % 超定系统，使用最小二乘解
        fprintf('系统为超定系统(m > n)，返回最小二乘解\n');
        solution = A \ b;
    else
        % 欠定系统，返回一个特解
        fprintf('系统为欠定系统(m < n)，返回一个特解\n');
        solution = A \ b;
    end
    
    % 验证解的正确性
    residual = norm(A * solution - b);
    fprintf('解的残差: %e\n', residual);
end

% 示例用法
function example_usage()
    % 示例1: 一般线性方程组
    fprintf('示例1: 一般线性方程组\n');
    A1 = [2, 1, 1; 
          1, 3, 2; 
          1, 0, 0];
    b1 = [4; 5; 1];
    x1 = solve_linear_system(A1, b1);
    fprintf('解: [%f, %f, %f]\n', x1);
    
    % 示例2: 超定系统
    fprintf('\n示例2: 超定系统\n');
    A2 = [1, 1; 
          2, 1; 
          1, 2];
    b2 = [2; 3; 4];
    x2 = solve_linear_system(A2, b2);
    fprintf('最小二乘解: [%f, %f]\n', x2);
    
    % 示例3: 奇异矩阵
    fprintf('\n示例3: 奇异矩阵\n');
    A3 = [1, 2; 
          2, 4];
    b3 = [3; 6];
    x3 = solve_linear_system(A3, b3);
    fprintf('奇异矩阵解: [%f, %f]\n', x3);
end