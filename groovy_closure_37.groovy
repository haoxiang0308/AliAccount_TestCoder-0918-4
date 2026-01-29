// Замыкание для фильтрации списка
def filterClosure = { list, predicate ->
    list.findAll(predicate)
}

// Пример использования
def numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]
def evenNumbers = filterClosure(numbers) { it % 2 == 0 }
println "Четные числа: $evenNumbers"

def longWords = filterClosure(["apple", "banana", "cherry", "date"]) { it.length() > 5 }
println "Длинные слова: $longWords"
