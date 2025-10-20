/**
 * Function that filters a list of strings based on a predicate
 * @param strings The input list of strings to filter
 * @param predicate A function that determines if a string should be included in the result
 * @return A new list containing only the strings that match the predicate
 */
fun filterStrings(strings: List<String>, predicate: (String) -> Boolean): List<String> {
    return strings.filter(predicate)
}

// Example usage:
fun main() {
    val originalList = listOf("apple", "banana", "cherry", "date", "elderberry")
    
    // Filter strings that have length greater than 5
    val filteredByLength = filterStrings(originalList) { it.length > 5 }
    println("Strings with length > 5: $filteredByLength")
    
    // Filter strings that start with 'a' or 'b'
    val filteredByPrefix = filterStrings(originalList) { it.startsWith('a') || it.startsWith('b') }
    println("Strings starting with 'a' or 'b': $filteredByPrefix")
    
    // Filter strings containing the letter 'e'
    val filteredByContent = filterStrings(originalList) { it.contains('e') }
    println("Strings containing 'e': $filteredByContent")
}