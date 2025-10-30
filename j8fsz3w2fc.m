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
        detA = det(A);
        if abs(detA) < eps
            warning('系数矩阵接近奇异，可能无唯一解');
            % 使用伪逆求解
            solution = pinv(A) * b;
        else
            % 使用左除求解（最有效的方法）
            solution = A \ b;
        end
    else
        % 对于非方阵，使用最小二乘法求解
        solution = A \ b;
    end
    
    % 验证解的正确性（可选）
    residual = norm(A * solution - b);
    if residual > 1e-10
        warning('解的精度可能较低，残差为: %e', residual);
    end
end

% 示例用法
% A = [2, 1; 1, -1];
% b = [3; 0];
% x = solve_linear_system(A, b);
% fprintf('解为: x1 = %.4f, x2 = %.4f\n', x(1), x(2));