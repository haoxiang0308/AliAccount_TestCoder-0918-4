// Замыкание для фильтрации списка чисел (оставляет только четные)
def filterEven = { list ->
    return list.findAll { it % 2 == 0 }
}

// Пример использования
def numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]
def evenNumbers = filterEven(numbers)

println "Исходный список: ${numbers}"
println "Отфильтрованный список (четные): ${evenNumbers}"
