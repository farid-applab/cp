//  Liskov’s Substitution Principle (LSP)

// Derived or child classes must be substitutable for their base or parent classes.
// In other words, if S is a subtype of T, then objects of type T in a program may be 
// replaced with objects of type S without altering any of the desirable properties of that program.



// When a child Class cannot perform the same actions as its parent Class, this can cause bugs.
// This principle aims to enforce consistency so that the parent Class 
// or its child Class can be used in the same way without any errors.




import Foundation

/*
class Green {
    func getColor() {
        print("Green")
    }
}

class Blue: Green {
    override func getColor() {
        print("Blue")
    }
}

let green: Green = Blue()
green.getColor() // Output: Blue
// Breakdown LSP 
*/

protocol Color {
    func getColor()
}

class Green: Color {
    func getColor() {
        print("Green")
    }
}

class Blue: Color {
    func getColor() {
        print("Blue")
    }
}

let green: Color = Green()
green.getColor() // Green

let blue: Color = Blue()
blue.getColor() // Blue

