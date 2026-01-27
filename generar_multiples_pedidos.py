#!/usr/bin/env python3
import random
import string
from pedido_pb2 import Pedido

def generar_nombre_aleatorio(longitud=8):
    """Genera un nombre aleatorio con la longitud especificada."""
    letras = string.ascii_lowercase
    return ''.join(random.choice(letras) for i in range(longitud)) + '.pb'

# Crear múltiples pedidos y guardarlos en archivos con nombres aleatorios
for i in range(5):
    # Crear un nuevo pedido
    pedido = Pedido()
    pedido.id_pedido = f"PED-2026-{str(i+1).zfill(3)}"
    pedido.cliente = f"Cliente {i+1}"
    pedido.cantidad = random.randint(1, 10)
    pedido.precio_total = round(random.uniform(10.0, 500.0), 2)
    pedido.direccion_envio = f"Dirección {i+1}, Ciudad, País"
    pedido.entregado = random.choice([True, False])

    # Generar nombre de archivo aleatorio
    nombre_archivo = generar_nombre_aleatorio()

    # Serializar el pedido y guardarlo en un archivo
    with open(nombre_archivo, 'wb') as f:
        f.write(pedido.SerializeToString())

    print(f"Pedido {i+1} serializado y guardado en '{nombre_archivo}'")
    print(f"  ID: {pedido.id_pedido}")
    print(f"  Cliente: {pedido.cliente}")
    print(f"  Cantidad: {pedido.cantidad}")
    print(f"  Precio total: ${pedido.precio_total}")
    print(f"  Entregado: {pedido.entregado}")
    print()

print("Archivos generados:")
import os
archivos = [f for f in os.listdir('.') if f.endswith('.pb')]
for archivo in sorted(archivos):
    print(f"  - {archivo}")
