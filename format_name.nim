import std/strutils
import std/random
import std/os

# Función para generar un nombre de archivo aleatorio
proc generateRandomFilename(): string =
  result = ""
  for i in 0..9:
    result.add(chr(rand(25) + 97))  # Letras minúsculas a-z
  result.add(".txt")

# Función para formatear el nombre completo
proc formatFullName(firstName, lastName: string): string =
  result = firstName.capitalizeAscii() & " " & lastName.capitalizeAscii()

# Ejemplo de uso
let firstName = "juan"
let lastName = "pérez"
let fullName = formatFullName(firstName, lastName)

# Generar nombre de archivo aleatorio
let filename = generateRandomFilename()

# Guardar el nombre formateado en el archivo
writeFile(filename, fullName)

echo "Nombre completo formateado: ", fullName
echo "Guardado en archivo: ", filename