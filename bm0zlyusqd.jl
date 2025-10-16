"""
    solve_quadratic(a, b, c)

Solves the quadratic equation ax^2 + bx + c = 0
Returns a tuple of the two solutions (x1, x2).
"""
function solve_quadratic(a, b, c)
    # Calculate the discriminant
    discriminant = b^2 - 4*a*c
    
    if discriminant > 0
        # Two real solutions
        x1 = (-b + sqrt(discriminant)) / (2*a)
        x2 = (-b - sqrt(discriminant)) / (2*a)
        return (x1, x2)
    elseif discriminant == 0
        # One real solution
        x = -b / (2*a)
        return (x, x)
    else
        # Complex solutions
        real_part = -b / (2*a)
        imag_part = sqrt(-discriminant) / (2*a)
        x1 = complex(real_part, imag_part)
        x2 = complex(real_part, -imag_part)
        return (x1, x2)
    end
end

# Example usage:
println("Example: solving x^2 - 5x + 6 = 0")
solutions = solve_quadratic(1, -5, 6)
println("Solutions: x1 = $(solutions[1]), x2 = $(solutions[2])")

println("\nExample: solving x^2 + 1 = 0 (complex solutions)")
solutions = solve_quadratic(1, 0, 1)
println("Solutions: x1 = $(solutions[1]), x2 = $(solutions[2])")

println("\nExample: solving x^2 - 2x + 1 = 0 (one solution)")
solutions = solve_quadratic(1, -2, 1)
println("Solutions: x1 = $(solutions[1]), x2 = $(solutions[2])")