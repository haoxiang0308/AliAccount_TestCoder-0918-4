# Definición de la variable para el nombre del ejecutable
EXECUTABLE_NAME = my_program

# Generar un nombre aleatorio para el archivo
RANDOM_FILE = $(shell mktemp --suffix=.txt)

# Regla por defecto
all: random_file

# Regla para crear el archivo con nombre aleatorio que contiene el nombre del ejecutable
random_file:
	@echo $(EXECUTABLE_NAME) > $(RANDOM_FILE)
	@echo "Nombre del ejecutable guardado en archivo: $(RANDOM_FILE)"

# Opcional: Regla para limpiar (borrar) el archivo generado
clean:
	rm -f $(RANDOM_FILE)
	@echo "Archivo aleatorio eliminado"