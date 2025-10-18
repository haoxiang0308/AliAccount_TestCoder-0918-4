/**
 * Функция, которая фильтрует список строк по заданному предикату.
 * @param strings Список строк для фильтрации
 * @param predicate Функция-предикат для определения, какие строки оставить
 * @return Отфильтрованный список строк
 */
fun filterStrings(strings: List<String>, predicate: (String) -> Boolean): List<String> {
    return strings.filter(predicate)
}

// Пример использования:
fun main() {
    val strings = listOf("hello", "world", "kotlin", "programming", "code")
    val filtered = filterStrings(strings) { it.length > 5 }
    println(filtered) // Выведет: [kotlin, programming]
}