#!/bin/bash

# Generar nombre aleatorio para el archivo de salida
FILENAME=$(openssl rand -hex 8).txt

# Ejecutar Terraform y guardar las salidas en el archivo
terraform output > "$FILENAME"

echo "Salidas guardadas en: $FILENAME"
cat "$FILENAME"