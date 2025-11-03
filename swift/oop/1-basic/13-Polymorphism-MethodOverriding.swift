// Method overriding is Run-Time Polymorphism (Dynamic Polymorphism).
// Make Run-Time Polymorphism to use Inheritance, protocols, overriding.

protocol Account {
    func accountType() -> String
    func calculateProfit() -> Double
}

class BankAccount: Account {
    var accountNumber: String
    var balance: Double

    init(accountNumber: String, balance: Double) {
        self.accountNumber = accountNumber
        self.balance = balance
    }

    // Default implementations
    func accountType() -> String {
        return "Basic Bank Account"
    }

    func calculateProfit() -> Double {
        return 0.0
    }
}

class SavingsAccount: BankAccount {
    override func accountType() -> String {
        return "Savings Account"
    }

    override func calculateProfit() -> Double {
        return balance * 0.04
    }
}

class FixedDepositAccount: BankAccount {
    override func accountType() -> String {
        return "Fixed Deposit Account"
    }

    override func calculateProfit() -> Double {
        return balance * 0.07
    }
}


let accounts: [Account] = [
    SavingsAccount(accountNumber: "S123", balance: 1000),
    FixedDepositAccount(accountNumber: "F456", balance: 5000),
    BankAccount(accountNumber: "B789", balance: 200)
]

for account: any Account in accounts {
    print("Type: \(account.accountType()), Profit: \(account.calculateProfit())")
}
