// Composition is a form of association where the child’s lifecycle is dependent on the parent’s lifecycle. 
// If the parent object is destroyed, the child objects are also destroyed. 
// This implies a strong relationship and ownership.

// Relationship “part-of”.

import Foundation

class House {
    // Inner Room class
    private class Room {
        private var name: String

        init(name: String) {
            self.name = name
        }

        func getName() -> String {
            return name
        }
    }

    private var rooms: [Room] = []

    init() {
        rooms.append(Room(name: "Living Room"))
        rooms.append(Room(name: "Bedroom"))
    }

    func getRooms() -> [String] {
        return rooms.map { $0.getName() }
    }
}

let house: House = House()
print(house.getRooms()) // Output: ["Living Room", "Bedroom"]
