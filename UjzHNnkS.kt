fun filterStringsByLength(strings: List<String>, minLength: Int = 3): List<String> {
    return strings.filter { it.length > minLength }
}

// Пример использования
fun main() {
    val inputStrings = listOf("hi", "hello", "world", "a", "test", "Kotlin")
    val filteredStrings = filterStringsByLength(inputStrings)
    println("Original: $inputStrings")
    println("Filtered (length > 3): $filteredStrings")
}