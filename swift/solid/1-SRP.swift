// Single Responsibility Principle (SRP)

// A class should have only one reason to change.
// In other words, every class should have only one responsibility.


import Foundation

// Class for baking bread
class BreadBaker {
    func bakeBread() {
        print("Baking high-quality bread...")
    }
}

// Class for managing inventory
class InventoryManager {
    func manageInventory() {
        print("Managing inventory...")
    }
}

// Class for ordering supplies
class SupplyOrder {
    func orderSupplies() {
        print("Ordering supplies...")
    }
}

// Class for serving customers
class CustomerService {
    func serveCustomer() {
        print("Serving customers...")
    }
}

// Class for cleaning the bakery
class BakeryCleaner {
    func cleanBakery() {
        print("Cleaning the bakery...")
    }
}


class User {}

class UserService {
  func createUser(user: User) {
    print("createUser")
    
  }
  func deleteUser(userId: String) {
    print("deleteUser")
  }
}

class NotificationService {
  func notifyUser(userId: String, message: String) {
     print("Logic to notify user")
  }
}

// Main execution
let baker: BreadBaker = BreadBaker()
let inventoryManager: InventoryManager = InventoryManager()
let supplyOrder: SupplyOrder = SupplyOrder()
let customerService: CustomerService = CustomerService()
let cleaner: BakeryCleaner = BakeryCleaner()

let userService: UserService = UserService()
let notificationService: NotificationService = NotificationService()


// Each class focuses on its specific responsibility
baker.bakeBread()
inventoryManager.manageInventory()
supplyOrder.orderSupplies()
customerService.serveCustomer()
cleaner.cleanBakery()

userService.createUser(user: User())
userService.deleteUser(userId: "123")
notificationService.notifyUser(userId: "123", message: "Notify")