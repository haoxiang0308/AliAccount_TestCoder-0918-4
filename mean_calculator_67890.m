function result = mean_calculator(data)
% MEAN_CALCULATOR Вычисляет среднее значение массива
%    result = MEAN_CALCULATOR(data) возвращает среднее значение элементов в массиве data
    
    if isempty(data)
        result = NaN; % Возвращаем NaN для пустого массива
    else
        result = sum(data(:)) / numel(data); % Вычисляем среднее значение
    end
end