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
    static var origin: Point {
        return Point(x: 0.0, y: 0.0)
    }
}

// Example usage:
let point1 = Point(x: 3.5, y: 7.2)
let point2 = Point(x: -2.0, y: 4.8)
let origin = Point.origin

print("Point 1: (\(point1.x), \(point1.y))")
print("Point 2: (\(point2.x), \(point2.y))")
print("Origin: (\(origin.x), \(origin.y))")