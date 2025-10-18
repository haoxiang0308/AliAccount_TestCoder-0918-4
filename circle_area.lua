function calculateCircleArea(radius)
    local pi = 3.14159
    return pi * radius * radius
end

-- Пример использования
local radius = 5
local area = calculateCircleArea(radius)
print("Площадь круга с радиусом " .. radius .. " равна " .. area)