# Makefile para el programa Fortran que lee datos de un archivo 
# y los guarda en otro archivo con nombre aleatorio

FC = gfortran
FFLAGS = -O2 -Wall
PROGRAM = leer_guardar_random
SOURCE = leer_guardar_random.f90
INPUT_FILE = datos_entrada.txt
OUTPUT_FILE_PATTERN = salida_*.txt

all: $(PROGRAM)

$(PROGRAM): $(SOURCE)
	$(FC) $(FFLAGS) -o $(PROGRAM) $(SOURCE)

run: $(PROGRAM)
	./$(PROGRAM)

clean:
	rm -f $(PROGRAM)
	rm -f $(OUTPUT_FILE_PATTERN)

test: $(PROGRAM)
	@echo "Ejecutando el programa..."
	./$(PROGRAM)
	@echo "Buscando archivos de salida..."
	ls -la salida_*.txt

.PHONY: all run clean test