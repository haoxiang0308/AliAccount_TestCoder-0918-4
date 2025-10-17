// Замыкание Groovy для фильтрации списка
def filterClosure = { list ->
    return list.findAll { it > 0 } // Фильтрует только положительные числа
}

// Пример использования
def numbers = [-2, -1, 0, 1, 2, 3, 4, 5]
def filteredNumbers = filterClosure(numbers)
println "Исходный список: $numbers"
println "Отфильтрованный список: $filteredNumbers"