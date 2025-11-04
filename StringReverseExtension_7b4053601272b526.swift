// Swift extension to add reverse method to String type

extension String {
    /// Returns a new string with the characters in reverse order
    func reversed() -> String {
        return String(self.reversed())
    }
    
    /// Reverses the string in place
    mutating func reverse() {
        self = String(self.reversed())
    }
}

// Example usage:
// let originalString = "Hello, World!"
// let reversedString = originalString.reversed()  // "!dlroW ,olleH"
// 
// var mutableString = "Hello"
// mutableString.reverse()  // mutableString is now "olleH"