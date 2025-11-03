import Foundation

/// A structure representing a point with x and y coordinates
struct Point {
    var x: Double
    var y: Double
    
    /// Initializes a point with the given x and y coordinates
    init(x: Double, y: Double) {
        self.x = x
        self.y = y
    }
    
    /// Returns a point at the origin (0, 0)
    static let origin = Point(x: 0.0, y: 0.0)
}

// Example usage:
let point = Point(x: 3.5, y: 7.2)
print("Point coordinates: (\(point.x), \(point.y))")

let originPoint = Point.origin
print("Origin coordinates: (\(originPoint.x), \(originPoint.y))")