function solution = solve_linear_system(A, b)
% solve_linear_system 求解线性方程组 Ax = b
%
% 输入:
%   A - 系数矩阵 (n×n)
%   b - 常数向量 (n×1)
%
% 输出:
%   solution - 方程组的解向量 (n×1)

% 获取矩阵维度
[n, m] = size(A);

% 检查是否为方阵
if n ~= m
    error('系数矩阵A必须是方阵');
end

% 检查b的维度
if length(b) ~= n
    error('常数向量b的维度与A的行数不匹配');
end

% 显示原方程组
fprintf('线性方程组:\n');
for i = 1:n
    for j = 1:m
        if j > 1
            fprintf(' + ');
        end
        fprintf('%g * x%d', A(i,j), j);
    end
    fprintf(' = %g\n', b(i));
end
fprintf('\n');

% 方法1: 使用MATLAB反斜杠运算符（最推荐）
solution_method1 = A \ b;

% 方法2: 使用inv函数（数值稳定性较差）
if cond(A) < 1e10
    solution_method2 = inv(A) * b;
else
    warning('矩阵条件数过大，使用inv可能产生数值不稳定的结果');
    solution_method2 = NaN(n, 1);
end

% 方法3: 使用高斯消元法（手动实现）
A_augmented = [A, b];
solution_method3 = gaussian_elimination(A_augmented);

% 显示结果
fprintf('=== 解法比较 ===\n');
fprintf('方法1 (反斜杠运算符): ||Ax-b|| = %.2e\n', norm(A*solution_method1 - b));
fprintf('方法2 (逆矩阵):         ||Ax-b|| = %.2e\n', norm(A*solution_method2 - b));
fprintf('方法3 (高斯消元):       ||Ax-b|| = %.2e\n', norm(A*solution_method3 - b));
fprintf('\n');

% 返回使用反斜杠运算符得到的解（最稳定的方法）
solution = solution_method1;

fprintf('最终解:\n');
for i = 1:n
    fprintf('x%d = %.6f\n', i, solution(i));
end
end

function x = gaussian_elimination(A_aug)
% 高斯消元法求解线性方程组
[n, m] = size(A_aug);
x = zeros(n, 1);

% 前向消元
for k = 1:n-1
    % 寻找主元
    [~, max_idx] = max(abs(A_aug(k:n, k)));
    max_idx = max_idx + k - 1;
    
    % 交换行
    if max_idx ~= k
        temp = A_aug(k, :);
        A_aug(k, :) = A_aug(max_idx, :);
        A_aug(max_idx, :) = temp;
    end
    
    % 消元
    for i = k+1:n
        factor = A_aug(i, k) / A_aug(k, k);
        A_aug(i, k:m) = A_aug(i, k:m) - factor * A_aug(k, k:m);
    end
end

% 回代求解
for i = n:-1:1
    x(i) = A_aug(i, m);
    for j = i+1:n
        x(i) = x(i) - A_aug(i, j) * x(j);
    end
    x(i) = x(i) / A_aug(i, i);
end
end
