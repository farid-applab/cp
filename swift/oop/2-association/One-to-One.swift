// Association represents a relationship where objects of one class are linked to objects of another class.
// Association is “uses-a” relationship

// Unidirectional Association:
// This association is the one in which one class is aware and associated with another class; the reverse is not true. 

// Bidirectional Association:
// In this type of association, the classes are aware of each other and interact with one another.


// In a one-to-one association, each object of a class is associated with exactly one object of another class. 
// For example, a Person class and a Passport class where each person has exactly one passport.

// Person - Passport Association
// The Person knows or uses a Passport.
// A Passport is not meant to be shared among multiple persons.
// If the Person is deleted, the Passport might still exist in the system (e.g., history or tracking).
// Person ↔ Passport is best modeled as a one-to-one unidirectional Association.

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
    private let _passport: Passport

    init(passport: Passport) {
        self._passport = passport
    }

    var passport: Passport {
        return _passport
    }

    func getPassport() -> Passport {
        return _passport
    }
}


let passport: Passport = Passport(number: "ABC123456")
let person: Person = Person(passport: passport)
print(person.getPassport().getNumber()) 
