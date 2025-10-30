// Groovy closure to manipulate collections
def collectionProcessor = { collection ->
    // Example closure that filters even numbers, squares them, and returns a sorted list
    collection.findAll { it % 2 == 0 }  // Filter even numbers
             .collect { it * it }       // Square each number
             .sort()                    // Sort the results
}

// Test the closure with a sample collection
def numbers = [5, 2, 8, 1, 9, 4, 3, 6]
def result = collectionProcessor(numbers)

println "Original collection: ${numbers}"
println "Processed collection (even numbers squared and sorted): ${result}"

// Another example: closure for string manipulation
def stringProcessor = { strings ->
    strings.collect { it.toUpperCase() }  // Convert to uppercase
           .findAll { it.length() > 3 }   // Filter strings with length > 3
}

def words = ["hello", "hi", "groovy", "code", "closure", "a"]
def processedWords = stringProcessor(words)

println "\nOriginal strings: ${words}"
println "Processed strings (uppercase, length > 3): ${processedWords}"

// Closure that combines multiple operations
def complexProcessor = { list ->
    list.findAll { it instanceof Number }  // Only numbers
         .collect { it * 2 }               // Double each number
         .inject(0) { acc, val -> acc + val }  // Sum all values
}

def mixedList = [1, "hello", 3, "world", 5, 7, "groovy"]
def sumOfDoubledNumbers = complexProcessor(mixedList)

println "\nMixed list: ${mixedList}"
println "Sum of doubled numbers: ${sumOfDoubledNumbers}"