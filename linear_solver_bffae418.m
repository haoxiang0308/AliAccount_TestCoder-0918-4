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
        error('系数矩阵A的行数必须与常数向量b的长度相等');
    end
    
    % 检查矩阵是否为方阵（对于唯一解的情况）
    if m == n
        % 检查矩阵是否奇异
        if rcond(A) < eps
            warning('系数矩阵接近奇异，解可能不唯一或不存在');
            solution = A \ b;  % 使用最小二乘解
        else
            solution = A \ b;  % 使用MATLAB内置求解器
        end
    elseif m > n
        % 超定系统（方程数多于未知数），使用最小二乘解
        solution = A \ b;
        fprintf('系统为超定系统，返回最小二乘解\n');
    else
        % 欠定系统（方程数少于未知数），返回基本解
        solution = A \ b;
        fprintf('系统为欠定系统，返回基本解\n');
    end
    
    % 验证解的正确性
    residual = A * solution - b;
    fprintf('解的残差范数: %.2e\n', norm(residual));
end