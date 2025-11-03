// An object is an instance of a class.

// A class is like a blueprint for a house.
// An object is the actual house built from that blueprint.

// Each object has its own copy of the class’s properties and can act independently.

class BankAccount {
    var name: String
    var balance: Double
    
    init(name: String, balance: Double) {
        self.name = name
        self.balance = balance
    }
    
    func deposit(_ amount: Double) {
        balance += amount
    }

    func getBalance() -> Double {
        return balance
    }
}

let acount1: BankAccount = BankAccount(name: "Alice", balance: 500)
acount1.deposit(1000)

print(acount1.getBalance())

let acount2: BankAccount = BankAccount(name: "Bob", balance: 500)
acount2.deposit(2000)

print(acount2.getBalance())