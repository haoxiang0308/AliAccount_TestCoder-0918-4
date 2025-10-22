fun filterStrings(strings: List<String>, predicate: (String) -> Boolean): List<String> {
    return strings.filter(predicate)
}

// Example usage:
fun main() {
    val stringList = listOf("apple", "banana", "cherry", "avocado", "grape", "apricot")
    
    // Filter strings that start with 'a'
    val filtered = filterStrings(stringList) { it.startsWith('a') }
    println("Strings starting with 'a': $filtered")
    
    // Filter strings with length greater than 5
    val longStrings = filterStrings(stringList) { it.length > 5 }
    println("Strings with length > 5: $longStrings")
    
    // Filter strings containing the letter 'e'
    val stringsWithE = filterStrings(stringList) { it.contains('e') }
    println("Strings containing 'e': $stringsWithE")
}
