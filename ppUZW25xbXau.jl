# Función para resolver una ecuación lineal de la forma ax + b = 0
function solve_linear(a::Number, b::Number)
    """
    Resuelve la ecuación lineal ax + b = 0
    Retorna el valor de x que satisface la ecuación
    """
    if a == 0
        if b == 0
            return "Infinitas soluciones (0 = 0)"
        else
            return "No tiene solución (ecuación inconsistente)"
        end
    else
        x = -b / a
        return x
    end
end

# Ejemplo de uso
println("Ejemplos de uso:")
println("Para la ecuación 2x + 4 = 0, x = ", solve_linear(2, 4))
println("Para la ecuación 5x - 10 = 0, x = ", solve_linear(5, -10))
println("Para la ecuación 0x + 0 = 0, resultado = ", solve_linear(0, 0))
println("Para la ecuación 0x + 3 = 0, resultado = ", solve_linear(0, 3))