# Definir la variable para el nombre del ejecutable
EXECUTABLE_NAME := my_program

# Generar un nombre de archivo aleatorio usando una combinación de fecha y tiempo
RANDOM_FILE := temp_$(shell date +%s%N).txt

# Regla para crear el archivo con el nombre aleatorio
create_random_file:
	@echo "Nombre del ejecutable: $(EXECUTABLE_NAME)" > $(RANDOM_FILE)
	@echo "Archivo creado: $(RANDOM_FILE)"

# Regla por defecto
.PHONY: all
all: create_random_file