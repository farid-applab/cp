// Association represents a relationship where objects of one class are linked to objects of another class.
// Association is “uses-a” relationship

// Unidirectional Association:
// This association is the one in which one class is aware and associated with another class; the reverse is not true. 

// Bidirectional Association:
// In this type of association, the classes are aware of each other and interact with one another.

//  One-to-Many and Many-to-One relationships are indeed two sides of the same coin, but from different perspectives.



import Foundation

class Person {
    let name: String
    
    init(name: String) {
        self.name = name
    }
}

class Passport {
    let number: String
    weak var owner: Person?

    init(number: String, owner: Person?) {
        self.number = number
        self.owner = owner
    }

    func getNumber() -> String {
        return number
    }

    func getOwnerName() -> String {
        return owner?.name ?? "No owner"
    }
}

// Many-to-One Association Example
let person: Person = Person(name: "John Lee")

let passport1: Passport = Passport(number: "ABC123456", owner: person)
let passport2: Passport = Passport(number: "ABC987654", owner: person)

print("Passport 1 owner: \(passport1.getOwnerName())")
print("Passport 2 owner: \(passport2.getOwnerName())")
