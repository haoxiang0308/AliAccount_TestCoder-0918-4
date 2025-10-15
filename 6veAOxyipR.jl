function solve_quadratic(a, b, c)
    # Вычисляем дискриминант
    discriminant = b^2 - 4*a*c
    
    # Вычисляем корни
    if discriminant >= 0
        # Вещественные корни
        sqrt_discriminant = sqrt(discriminant)
        root1 = (-b + sqrt_discriminant) / (2*a)
        root2 = (-b - sqrt_discriminant) / (2*a)
        return (root1, root2)
    else
        # Комплексные корни
        sqrt_discriminant = sqrt(Complex(discriminant))
        root1 = (-b + sqrt_discriminant) / (2*a)
        root2 = (-b - sqrt_discriminant) / (2*a)
        return (root1, root2)
    end
end

# Пример использования
# a, b, c = 1, -3, 2  # x^2 - 3x + 2 = 0
# roots = solve_quadratic(a, b, c)
# println("Корни уравнения: ", roots)