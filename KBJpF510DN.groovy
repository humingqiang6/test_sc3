// Groovy closure for filtering a list
// This closure takes a list and a condition, and returns filtered elements
def filterClosure = { list, condition ->
    return list.findAll(condition)
}

// Example usage:
// def numbers = [1, 2, 3, 4, 5]
// def evens = filterClosure(numbers) { it % 2 == 0 }
// println evens  // Output: [2, 4]

return filterClosure
