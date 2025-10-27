fun filterStrings(list: List<String>): List<String> {
    return list.filter { it.length > 3 }
}

// Пример использования
fun main() {
    val strings = listOf("hi", "hello", "cat", "elephant", "dog", "butterfly")
    val filtered = filterStrings(strings)
    println("Original: $strings")
    println("Filtered: $filtered")
}