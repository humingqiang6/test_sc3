-- Función para calcular el volumen de una esfera
function volumen_esfera(radio)
    local volumen = (4/3) * math.pi * (radio ^ 3)
    return volumen
end

-- Ejemplo de uso
print("Volumen de una esfera con radio 5: " .. volumen_esfera(5))