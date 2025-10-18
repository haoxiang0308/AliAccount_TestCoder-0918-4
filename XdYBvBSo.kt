fun filterStringsByPrefix(strings: List<String>, prefix: String): List<String> {
    return strings.filter { it.startsWith(prefix) }
}

// Пример использования
fun main() {
    val inputStrings = listOf("apple", "banana", "apricot", "cherry", "avocado", "blueberry")
    val filteredStrings = filterStringsByPrefix(inputStrings, "ap")
    println("Original: $inputStrings")
    println("Filtered (starts with 'ap'): $filteredStrings")
}