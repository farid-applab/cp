// Inheritance allows a class (child class) to inherit properties and methods from another class (parent class), 
// promoting code reusability and reducing redundancy. 


// Base class
class BankAccount {
    var name: String
    private(set) var balance: Double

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


class SavingsAccount: BankAccount {
    var profitRate: Double

    init(name: String, balance: Double, profitRate: Double) {
        self.profitRate = profitRate
        super.init(name: name, balance: balance)
    }

    func addInterest() {
        let interest = getBalance() * profitRate
        deposit(interest)
    }
}


class CheckingAccount: BankAccount {
    var overdraftLimit: Double

    init(name: String, balance: Double, overdraftLimit: Double) {
        self.overdraftLimit = overdraftLimit
        super.init(name: name, balance: balance)
    }

    override func withdraw(_ amount: Double) -> Bool {
        if amount <= getBalance() + overdraftLimit {
            deposit(-amount) // using deposit with negative amount to reduce balance
            return true
        }
        return false
    }
}

// SavingsAccount and CheckingAccount inherit from BankAccount

let savings = SavingsAccount(name: "Alice", balance: 1000, profitRate: 0.05)
savings.addInterest()
print("Savings Balance: \(savings.getBalance())") // Should include interest

let checking = CheckingAccount(name: "Bob", balance: 500, overdraftLimit: 200)
let success = checking.withdraw(650)
print("Withdrawal success: \(success)") // true
print("Checking Balance: \(checking.getBalance())") // Should be -150
