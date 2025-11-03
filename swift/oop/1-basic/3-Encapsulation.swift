// The meaning of Encapsulation, is to make sure that "sensitive" data is hidden from users.
// Hides internal data by restricting direct access and bundling with methods.
// Protect data and ensure controlled access.
// Hides data, protects internal state.
// Encapsulation = Data hiding + Controlled access.

class BankAccount {
    var name: String
    private var balance: Double
    
    init(name: String, balance: Double) {
        self.name = name
        self.balance = balance
    }
    
    func deposit(_ amount: Double) {
        balance += amount
    }

    func withdraw(_ amount: Double) -> Bool {
        if amount <= balance {
            balance -= amount
            return true
        }
       return false
    }

    func getBalance() -> Double {
        return balance
    }
}

// balance is marked private — cannot be accessed directly from outside.
// Access is controlled via methods like deposit(), withdraw(), and getBalance().

let alice: BankAccount = BankAccount(name: "Alice", balance: 500)
alice.deposit(1000)
print(alice.withdraw(20000))
print(alice.getBalance())
