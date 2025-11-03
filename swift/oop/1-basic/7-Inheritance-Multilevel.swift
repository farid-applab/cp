// Multilevel inheritance creating a chain or hierarchy of inheritance.
/*
class A{ }
class B: A{ }
class C: B{ }
*/

class Account {
    var accountNumber: String
    var balance: Double

    init(accountNumber: String, balance: Double) {
        self.accountNumber = accountNumber
        self.balance = balance
    }

    func deposit(_ amount: Double) {
        balance += amount
    }

    func withdraw(_ amount: Double) -> Bool {
        guard amount <= balance else { return false }
        balance -= amount
        return true
    }
}

class SavingsAccount: Account {
    var interestRate: Double

    init(accountNumber: String, balance: Double, interestRate: Double) {
        self.interestRate = interestRate
        super.init(accountNumber: accountNumber, balance: balance)
    }

    func addInterest() {
        balance += balance * interestRate
    }
}

class HighInterestSavingsAccount: SavingsAccount {
    var bonusInterestRate: Double

    init(accountNumber: String, balance: Double, interestRate: Double, bonusInterestRate: Double) {
        self.bonusInterestRate = bonusInterestRate
        super.init(accountNumber: accountNumber, balance: balance, interestRate: interestRate)
    }

    func addBonusInterest() {
        balance += balance * bonusInterestRate
    }
}

// HighInterestSavingsAccount inherits from SavingsAccount
// SavingsAccount inherits from Account
// Methods and properties from all ancestors are accessible in HighInterestSavingsAccount
// This chain is multilevel inheritance.

let highInterestAcc: HighInterestSavingsAccount = HighInterestSavingsAccount(accountNumber: "123456", balance: 1000, interestRate: 0.02, bonusInterestRate: 0.01)

highInterestAcc.deposit(500)
highInterestAcc.addInterest()       // Add base interest
highInterestAcc.addBonusInterest()  // Add bonus interest

print("Balance after interest: \(highInterestAcc.balance)")
