// Groovy closure for filtering a list
def filterClosure = { predicate ->
    return { list ->
        return list.findAll(predicate)
    }
}

// Example usage:
// def numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]
// def evenNumbers = filterClosure { it % 2 == 0 }(numbers)
// println evenNumbers  // Output: [2, 4, 6, 8, 10]

// Another example:
// def words = ["apple", "banana", "cherry", "date"]
// def longWords = filterClosure { it.length() > 5 }(words)
// println longWords  // Output: [banana, cherry]

// Simple version that just filters directly
def simpleFilter = { list, predicate ->
    return list.findAll(predicate)
}

return [filterClosure: filterClosure, simpleFilter: simpleFilter]