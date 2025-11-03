// Hierarchical inheritance a type of inheritance where multiple derived classes (subclasses) 
// inherit from a single base class (superclass)

/* 

class A{ }
class B: A{ }
class C: A{ }

class D: B{ }
class E: B{ }

class F: C{ }
class G: C{ }
...
*/

import Foundation

// Base class
class BankAccount {
    var accountHolder: String
    var balance: Double

    init(accountHolder: String, balance: Double) {
        self.accountHolder = accountHolder
        self.balance = balance
    }

    func deposit(amount: Double) {
        balance += amount
        print("\(amount) deposited. New balance: \(balance)")
    }

    func withdraw(amount: Double) {
        if amount <= balance {
            balance -= amount
            print("\(amount) withdrawn. New balance: \(balance)")
        } else {
            print("Insufficient funds.")
        }
    }

    func displayBalance() {
        print("Account Holder: \(accountHolder), Balance: \(balance)")
    }
}

// Subclass: SavingsAccount
class SavingsAccount: BankAccount {
    var profitRate: Double

    init(accountHolder: String, balance: Double, profitRate: Double) {
        self.profitRate = profitRate
        super.init(accountHolder: accountHolder, balance: balance)
    }

    func addInterest() {
        let interest = balance * profitRate
        deposit(amount: interest)
        print("Interest of \(interest) added.")
    }
}

// Subclass: CheckingAccount
class CheckingAccount: BankAccount {
    var overdraftLimit: Double

    init(accountHolder: String, balance: Double, overdraftLimit: Double) {
        self.overdraftLimit = overdraftLimit
        super.init(accountHolder: accountHolder, balance: balance)
    }

    override func withdraw(amount: Double) {
        if amount <= balance + overdraftLimit {
            balance -= amount
            print("\(amount) withdrawn. New balance: \(balance)")
        } else {
            print("Withdrawal exceeds overdraft limit.")
        }
    }
}

// Subclass: FixedDepositAccount
class FixedDepositAccount: BankAccount {
    var maturityPeriod: Int // in months

    init(accountHolder: String, balance: Double, maturityPeriod: Int) {
        self.maturityPeriod = maturityPeriod
        super.init(accountHolder: accountHolder, balance: balance)
    }

    func calculateMaturityAmount(profitRate: Double) -> Double {
        let maturityAmount = balance * pow((1 + profitRate), Double(maturityPeriod) / 12)
        return maturityAmount
    }
}

// Base Class: BankAccount
// Subclasses: SavingsAccount, CheckingAccount, FixedDepositAccount

let savings: SavingsAccount = SavingsAccount(accountHolder: "Alice", balance: 1000.0, profitRate: 0.05)
savings.addInterest()
savings.displayBalance()

let checking: CheckingAccount = CheckingAccount(accountHolder: "Bob", balance: 500.0, overdraftLimit: 200.0)
checking.withdraw(amount: 600.0)
checking.displayBalance()

let fixedDeposit: FixedDepositAccount = FixedDepositAccount(accountHolder: "Charlie", balance: 2000.0, maturityPeriod: 24)
let maturityAmount: Double = fixedDeposit.calculateMaturityAmount(profitRate: 0.04)
print("Maturity Amount after 24 months: \(maturityAmount)")
