//  Oject or class can inherit features from more than one parent object or parent class.
/*
class A{ }
class B{ }
class C: A, B{ }
*/

// ⚠️ Swift does not support multiple class inheritance directly — a class can inherit from only one class.
// However, Swift provides multiple inheritance of behavior through protocols.

protocol Taxable {
    func calculateTax() -> Double
}

protocol Insurable {
    func insuranceAmount() -> Double
}

class BankAccount {
    var name: String
    var balance: Double

    init(name: String, balance: Double) {
        self.name = name
        self.balance = balance
    }

    func getBalance() -> Double {
        return balance
    }
}

// ✅ A class inheriting from a base class AND conforming to multiple protocols
class PremiumAccount: BankAccount, Taxable, Insurable {
    func calculateTax() -> Double {
        return balance * 0.05
    }

    func insuranceAmount() -> Double {
        return balance * 0.8
    }
}

// Swift allows only single class inheritance, e.g., class A: B.
// Swift uses protocols to achieve multiple inheritance of behavior.
// A class can inherit from a base class and conform to multiple protocols.

let account: PremiumAccount = PremiumAccount(name: "Alice", balance: 10000)

print("Balance:", account.getBalance())
print("Tax:", account.calculateTax())
print("Insurance Coverage:", account.insuranceAmount())
