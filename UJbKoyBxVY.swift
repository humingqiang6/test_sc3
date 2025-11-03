struct Point {
    var x: Double
    var y: Double
    
    init(x: Double, y: Double) {
        self.x = x
        self.y = y
    }
    
    // Optional: initializer with default values
    init() {
        self.x = 0.0
        self.y = 0.0
    }
}
