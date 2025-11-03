// Polymorphism means having many forms. 
// In simple words, we can define polymorphism as the ability of an entity to behave different in different scenarios.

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

    func accountType() -> String {
        return "Generic Bank Account"
    }

    func getBalance() -> Double {
        return balance
    }
}


class SavingsAccount: BankAccount {
    override func accountType() -> String {
        return "Savings Account"
    }
}

class CheckingAccount: BankAccount {
    override func accountType() -> String {
        return "Checking Account"
    }
}

// accountType() is overridden in each subclass.
// This is runtime polymorphism (dynamic dispatch).

let accounts: [BankAccount] = [
    SavingsAccount(name: "Alice", balance: 1000),
    CheckingAccount(name: "Bob", balance: 500),
    BankAccount(name: "Charlie", balance: 300)
]

for account in accounts {
    print("\(account.name) has a \(account.accountType()) with balance: \(account.getBalance())")
}