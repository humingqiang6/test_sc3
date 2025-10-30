# Función para calcular la desviación estándar
calcular_desviacion <- function(datos) {
  if (!is.numeric(datos)) {
    stop("El vector debe contener solo valores numéricos.")
  }
  if (length(datos) == 0) {
    stop("El vector no puede estar vacío.")
  }
  
  desv <- sd(datos)
  return(desv)
}

# Ejemplo de uso
# datos_ejemplo <- c(1, 2, 3, 4, 5)
# resultado <- calcular_desviacion(datos_ejemplo)
# print(resultado)