# Función para calcular la desviación estándar
calcular_desviacion_estandar <- function(datos) {
  # Verificar que los datos no estén vacíos
  if (length(datos) == 0) {
    stop("El vector de datos está vacío")
  }
  
  # Calcular la desviación estándar
  desviacion_estandar <- sqrt(var(datos))
  
  return(desviacion_estandar)
}

# Ejemplo de uso:
# datos_ejemplo <- c(1, 2, 3, 4, 5, 6, 7, 8, 9, 10)
# resultado <- calcular_desviacion_estandar(datos_ejemplo)
# print(resultado)