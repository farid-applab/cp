// Association represents a relationship where objects of one class are linked to objects of another class.
// Association is “uses-a” relationship

// Unidirectional Association:
// This association is the one in which one class is aware and associated with another class; the reverse is not true. 

// Bidirectional Association:
// In this type of association, the classes are aware of each other and interact with one another.

// In a one-to-many association, an object of one class is associated with multiple objects of another class. 
// For example, a Teacher class and a Student class where one teacher can have multiple students.



import Foundation

class Passport {
    let number: String

    init(number: String) {
        self.number = number
    }

    func getNumber() -> String {
        return number
    }
}


class Person {
    private let _passports: [Passport]

    init(passports: [Passport]) {
        self._passports = passports
    }

    var passports: [Passport] {
        return _passports
    }

    func getPassports() -> [Passport] {
        return _passports
    }
}


// One-to-Many Association Example

let passport1: Passport = Passport(number: "ABC123456")
let passport2: Passport = Passport(number: "ABC987654")

let person: Person  = Person(passports: [passport1, passport2])

for passport: Passport in person.getPassports() {
    print("Passport Number: \(passport.getNumber())")
}
 
