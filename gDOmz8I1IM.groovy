#!/usr/bin/env groovy

// Variables para usar en las cadenas interpoladas
def nombre = "Juan"
def apellido = "Pérez"
def edad = 30
def ciudad = "Madrid"
def profesion = "desarrollador"

// Ejemplos de cadenas interpoladas en Groovy
println "Hola, me llamo ${nombre} ${apellido} y tengo ${edad} años."
println "Vivo en ${ciudad} y soy ${profesion}."
println "El cuadrado de mi edad es ${edad * edad}."
println "Mi nombre completo en mayúsculas es ${nombre.toUpperCase()} ${apellido.toUpperCase()}."

// Usando cadenas interpoladas en una lista
def saludo = "Hola ${nombre}"
def despedida = "Adiós ${nombre} ${apellido}"

println "${saludo}, ¡es un placer conocerte!"
println "${despedida}, ¡espero verte pronto!"

// Ejemplo con una estructura más compleja
def direccion = [calle: "Calle Falsa", numero: 123, ciudad: ciudad]
println "La dirección completa es: ${direccion.calle} ${direccion.numero}, ${direccion.ciudad}"