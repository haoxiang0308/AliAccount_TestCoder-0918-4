/**
 * A Kotlin function that filters a list of strings based on a given predicate
 * @param strings The input list of strings to filter
 * @param predicate A function that determines whether a string should be included in the result
 * @return A filtered list of strings
 */
fun filterStrings(strings: List<String>, predicate: (String) -> Boolean): List<String> {
    return strings.filter(predicate)
}

// Example usage
fun main() {
    val inputList = listOf("apple", "banana", "cherry", "date", "elderberry")
    
    // Filter strings that have length greater than 5
    val filteredByLength = filterStrings(inputList) { it.length > 5 }
    println("Strings with length > 5: $filteredByLength")
    
    // Filter strings that start with 'a' or 'e'
    val filteredByPrefix = filterStrings(inputList) { it.startsWith('a') || it.startsWith('e') }
    println("Strings starting with 'a' or 'e': $filteredByPrefix")
    
    // Filter strings containing the letter 'a'
    val filteredByContent = filterStrings(inputList) { it.contains('a') }
    println("Strings containing 'a': $filteredByContent")
}