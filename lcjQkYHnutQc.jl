# Function to solve quadratic equations in Julia
# Solves equations of the form ax^2 + bx + c = 0

function solve_quadratic(a, b, c)
    # Check if it's actually a quadratic equation
    if a == 0
        if b == 0
            # If both a and b are 0, there's no solution or infinite solutions
            if c == 0
                println("Infinite solutions (0 = 0)")
                return []
            else
                println("No solution (contradiction)")
                return []
            end
        else
            # Linear equation: bx + c = 0
            println("Not a quadratic equation. Solving linear equation.")
            return [-c / b]
        end
    end
    
    # Calculate discriminant
    discriminant = b^2 - 4*a*c
    
    if discriminant > 0
        # Two real solutions
        x1 = (-b + sqrt(discriminant)) / (2*a)
        x2 = (-b - sqrt(discriminant)) / (2*a)
        return [x1, x2]
    elseif discriminant == 0
        # One real solution
        x = -b / (2*a)
        return [x]
    else
        # Complex solutions
        real_part = -b / (2*a)
        imaginary_part = sqrt(-discriminant) / (2*a)
        x1 = complex(real_part, imaginary_part)
        x2 = complex(real_part, -imaginary_part)
        return [x1, x2]
    end
end

# Example usage:
println("Example: x^2 - 5x + 6 = 0")
solutions = solve_quadratic(1, -5, 6)
println("Solutions: ", solutions)

println("\nExample: x^2 - 2x + 1 = 0")
solutions = solve_quadratic(1, -2, 1)
println("Solutions: ", solutions)

println("\nExample: x^2 + 1 = 0")
solutions = solve_quadratic(1, 0, 1)
println("Solutions: ", solutions)