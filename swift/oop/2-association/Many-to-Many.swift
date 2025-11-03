// Association represents a relationship where objects of one class are linked to objects of another class.
// Association is “uses-a” relationship

// Unidirectional Association:
// This association is the one in which one class is aware and associated with another class; the reverse is not true. 

// Bidirectional Association:
// In this type of association, the classes are aware of each other and interact with one another.


// The Person knows or uses a Passport.
// A Passport is not meant to be shared among multiple persons.


import Foundation

class Passport {
    let number: String
    private var _holders: [Person] = []

    init(number: String) {
        self.number = number
    }

    func addHolder(_ person: Person) {
        if !_holders.contains(where: { $0 === person }) {
            _holders.append(person)
            person.addPassport(self) // maintain bidirectional link
        }
    }

    func getHolders() -> [Person] {
        return _holders
    }
}

class Person {
    let name: String
    private var _passports: [Passport] = []

    init(name: String) {
        self.name = name
    }

    func addPassport(_ passport: Passport) {
        if !_passports.contains(where: { $0 === passport }) {
            _passports.append(passport)
            passport.addHolder(self) // maintain bidirectional link
        }
    }

    func getPassports() -> [Passport] {
        return _passports
    }
}


let person1 = Person(name: "Alice")
let person2 = Person(name: "Bob")

let passport1 = Passport(number: "P123")
let passport2 = Passport(number: "P456")

// Setup many-to-many
person1.addPassport(passport1)
person1.addPassport(passport2)

person2.addPassport(passport1)

// Check holders of passport1
print("Passport \(passport1.number) holders:")
for holder in passport1.getHolders() {
    print("- \(holder.name)")
}

// Check passports of person1
print("\n\(person1.name)'s Passports:")
for passport in person1.getPassports() {
    print("- \(passport.number)")
}
