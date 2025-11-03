// Operator Overloading is Compile-Time Polymorphism (Static Polymorphism).

import Foundation

infix operator **: BitwiseShiftPrecedence
infix operator .*: MultiplicationPrecedence


struct Point {
    var x: Int
    var y: Int

    // Addition
    static func + (lhs: Point, rhs: Point) -> Point {
        Point(x: lhs.x + rhs.x, y: lhs.y + rhs.y)
    }

    // Subtraction
    static func - (lhs: Point, rhs: Point) -> Point {
        Point(x: lhs.x - rhs.x, y: lhs.y - rhs.y)
    }

    // Multiplication
    static func * (lhs: Point, rhs: Point) -> Point {
        Point(x: lhs.x * rhs.x, y: lhs.y * rhs.y)
    }
    
    // Multiplication By (a,b) / Scale By (a,b). 
    // (Operator + Method Overloading)
    static func * (point: Point, factors: (Int, Int)) -> Point {
        return Point(x: point.x * factors.0, y: point.y * factors.1)
    }

    // Division
    static func / (lhs: Point, rhs: Point) -> Point {
        Point(
            x: rhs.x != 0 ? lhs.x / rhs.x : 0,
            y: rhs.y != 0 ? lhs.y / rhs.y : 0
        )
    }

    // Modulo
    static func % (lhs: Point, rhs: Point) -> Point {
        Point(
            x: rhs.x != 0 ? lhs.x % rhs.x : 0,
            y: rhs.y != 0 ? lhs.y % rhs.y : 0
        )
    }

    // Bitwise XOR
    static func ^ (lhs: Point, rhs: Point) -> Point {
        Point(x: lhs.x ^ rhs.x, y: lhs.y ^ rhs.y)
    }

    // Exponentiation (**)
    static func ** (lhs: Point, rhs: Point) -> Point {
        let xPow = Int(pow(Double(lhs.x), Double(rhs.x)))
        let yPow = Int(pow(Double(lhs.y), Double(rhs.y)))
        return Point(x: xPow, y: yPow)
    }
    
    // Scale x by a and y by b
    func scaled(x a: Int, y b: Int) -> Point {
        return Point(x: self.x * a, y: self.y * b)
    }


    // Equality
    static func == (lhs: Point, rhs: Point) -> Bool {
        return lhs.x == rhs.x && lhs.y == rhs.y
    }

    // Less than (lexicographical)
    static func < (lhs: Point, rhs: Point) -> Bool {
        if lhs.x == rhs.x {
            return lhs.y < rhs.y
        }
        return lhs.x < rhs.x
    }

    // Greater than (lexicographical)
    static func > (lhs: Point, rhs: Point) -> Bool {
        if lhs.x == rhs.x {
            return lhs.y > rhs.y
        }
        return lhs.x > rhs.x
    }
}

var p1: Point = Point(x: 2, y: 3)
let p2: Point = Point(x: 3, y: 2)

print(p1 + p2)  // (5, 5)
print(p1 - p2)  // (-1, 1)
print(p1 * p2)  // (6, 6)
print(p1 / p2)  // (0, 1)
print(p1 % p2)  // (2, 1)
print(p1 ^ p2)  // (1, 1) -- Bitwise XOR
print(p1 ** p2) // (8, 9) -- 2³ = 8, 3² = 9

print(p1 * (2, 3)) // (4, 9) -- (Operator + Method Overloading) 


let x: Point = Point(x: 2, y: 3)
let y: Point = Point(x: 3, y: 2)

 
print(x == y)      // false
print(x < y)       // true
print(x > y)       // false
