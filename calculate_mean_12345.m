function result = calculate_mean(data)
% CALCULATE_MEAN Вычисляет среднее значение массива
%    result = CALCULATE_MEAN(data) возвращает среднее значение элементов в массиве data
    
    if isempty(data)
        result = NaN; % Возвращаем NaN для пустого массива
    else
        result = sum(data(:)) / numel(data); % Вычисляем среднее значение
    end
end