import strutils, random, os

# Inicializar generador de números aleatorios
randomize()

# Nombre completo
let fullName = "juan perez gomez"

# Formatear nombre: primera letra mayúscula, resto minúsculas
var formattedName = ""
var capitalizeNext = true
for c in fullName:
  if c == ' ':
    formattedName.add(c)
    capitalizeNext = true
  elif capitalizeNext:
    formattedName.add(toUpperAscii(c))
    capitalizeNext = false
  else:
    formattedName.add(toLowerAscii(c))

# Generar nombre de archivo aleatorio
let fileName = "nombre_formateado_" & $rand(10000) & ".txt"

# Guardar nombre formateado en archivo
writeFile(fileName, formattedName)

echo "Nombre formateado: ", formattedName
echo "Guardado en archivo: ", fileName