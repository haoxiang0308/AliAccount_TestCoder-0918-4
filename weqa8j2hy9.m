function solution = solve_linear_system(A, b)
% SOLVE_LINEAR_SYSTEM 求解线性方程组 Ax = b
% 输入:
%   A - 系数矩阵
%   b - 常数向量
% 输出:
%   solution - 方程组的解向量

    % 检查矩阵维度是否匹配
    if size(A, 1) ~= length(b)
        error('系数矩阵A的行数必须与常数向量b的长度相同');
    end
    
    % 检查矩阵是否为方程组（对于唯一解的情况）
    if size(A, 1) ~= size(A, 2)
        warning('系数矩阵不是方阵，可能没有唯一解');
        % 使用最小二乘解
        solution = A \ b;
    else
        % 检查矩阵的行列式
        detA = det(A);
        if abs(detA) < 1e-10
            warning('系数矩阵接近奇异，可能没有唯一解');
            % 使用伪逆求解
            solution = pinv(A) * b;
        else
            % 使用左除求解（MATLAB推荐的方法）
            solution = A \ b;
        end
    end
    
    % 验证解的正确性
    residual = A * solution - b;
    fprintf('解的残差范数: %f\n', norm(residual));
    
    % 显示解
    fprintf('线性方程组的解为:\n');
    for i = 1:length(solution)
        fprintf('x(%d) = %.6f\n', i, solution(i));
    end
end

% 示例用法
function example_usage()
    fprintf('=== 示例 1: 三元线性方程组 ===\n');
    % 例如解方程组:
    % 2x + 3y - z = 1
    % 4x + y + 3z = 7
    % -2x + 2y + z = 2
    A1 = [2, 3, -1;
          4, 1, 3;
          -2, 2, 1];
    b1 = [1; 7; 2];
    x1 = solve_linear_system(A1, b1);
    
    fprintf('\n=== 示例 2: 二元线性方程组 ===\n');
    % 例如解方程组:
    % 3x + 2y = 7
    % x - y = 1
    A2 = [3, 2;
          1, -1];
    b2 = [7; 1];
    x2 = solve_linear_system(A2, b2);
    
    fprintf('\n=== 示例 3: 奇异矩阵 ===\n');
    % 例如解方程组:
    % x + y = 2
    % 2x + 2y = 4 (线性相关)
    A3 = [1, 1;
          2, 2];
    b3 = [2; 4];
    x3 = solve_linear_system(A3, b3);
end