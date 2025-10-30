// Ejemplo de cadenas interpoladas en Groovy
def name = "Groovy"
def version = 3.0
def message = "¡Hola, ${name} ${version}!"
def randomValue = Math.random()

// Guardar en un archivo con nombre aleatorio
def randomFileName = "archivo_aleatorio_${System.currentTimeMillis()}.txt"
new File(randomFileName).withWriter('UTF-8') { writer ->
    writer.writeLine(message)
    writer.writeLine("Valor aleatorio: ${randomValue}")
    writer.writeLine("Nombre del archivo: ${randomFileName}")
}

println "Cadenas interpoladas guardadas en: ${randomFileName}"