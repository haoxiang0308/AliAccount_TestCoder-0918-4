#!/usr/bin/env groovy

// Definindo um closure para manipular coleções
def processCollection = { collection ->
    return collection.findAll { it > 5 }.collect { it * 2 }.sort()
}

// Exemplo de uso do closure
def numbers = [1, 3, 7, 8, 2, 9, 4, 10, 6]
def result = processCollection(numbers)

println "Coleção original: ${numbers}"
println "Resultado após aplicar o closure: ${result}"

// Outro exemplo com strings
def processStrings = { strings ->
    return strings.findAll { it.length() > 3 }.collect { it.toUpperCase() }
}

def words = ["hello", "hi", "groovy", "programming", "ok", "code"]
def stringResult = processStrings(words)

println "Coleção de strings original: ${words}"
println "Resultado após aplicar o closure: ${stringResult}"

// Demonstração de closure com it implícito
def squaredNumbers = numbers.collect { it * it }.findAll { it > 25 }
println "Quadrados maiores que 25: ${squaredNumbers}"