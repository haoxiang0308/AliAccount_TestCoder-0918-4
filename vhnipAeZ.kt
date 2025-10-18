fun filterStringsByContains(strings: List<String>, substring: String): List<String> {
    return strings.filter { it.contains(substring) }
}

// Пример использования
fun main() {
    val inputStrings = listOf("hello world", "kotlin programming", "filter example", "test string", "contains word")
    val filteredStrings = filterStringsByContains(inputStrings, "ing")
    println("Original: $inputStrings")
    println("Filtered (contains 'ing'): $filteredStrings")
}