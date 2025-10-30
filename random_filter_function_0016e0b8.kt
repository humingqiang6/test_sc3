fun filterStrings(stringList: List<String>): List<String> {
    return stringList.filter { it.length > 3 }
}

// Пример использования
fun main() {
    val strings = listOf("hi", "hello", "world", "kotlin", "a", "test")
    val filtered = filterStrings(strings)
    println("Отфильтрованные строки: $filtered")
}
