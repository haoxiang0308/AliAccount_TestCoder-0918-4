function result = mean_func(data)
    % Вычисление среднего значения элементов вектора или массива
    result = sum(data(:)) / numel(data);
end