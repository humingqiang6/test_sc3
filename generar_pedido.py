#!/usr/bin/env python3
import random
import string
from pedido_pb2 import Pedido

def generar_nombre_aleatorio(longitud=8):
    """Genera un nombre aleatorio con la longitud especificada."""
    letras = string.ascii_lowercase
    return ''.join(random.choice(letras) for i in range(longitud)) + '.pb'

# Crear un nuevo pedido
pedido = Pedido()
pedido.id_pedido = "PED-2026-001"
pedido.cliente = "Juan Pérez"
pedido.cantidad = 5
pedido.precio_total = 149.99
pedido.direccion_envio = "Calle Principal 123, Ciudad, País"
pedido.entregado = False

# Generar nombre de archivo aleatorio
nombre_archivo = generar_nombre_aleatorio()

# Serializar el pedido y guardarlo en un archivo
with open(nombre_archivo, 'wb') as f:
    f.write(pedido.SerializeToString())

print(f"Pedido serializado y guardado en '{nombre_archivo}'")
print(f"Detalles del pedido:")
print(f"  ID: {pedido.id_pedido}")
print(f"  Cliente: {pedido.cliente}")
print(f"  Cantidad: {pedido.cantidad}")
print(f"  Precio total: ${pedido.precio_total}")
print(f"  Dirección: {pedido.direccion_envio}")
print(f"  Entregado: {pedido.entregado}")
