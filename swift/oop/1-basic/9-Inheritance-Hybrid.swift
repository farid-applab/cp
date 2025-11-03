// Hybrid inheritance combines multiple types of inheritance within a single class hierarchy.
// It typically mixes: Single inheritanc, Multiple inheritance, Multilevel inheritance, Hierarchical inheritance.

/*

Hierarchical Inheritance 
class A{ }
class B: A{ }
class C: A{ }

Multiple Inheritace 
class D: A, B, C {}

*/

// ⚠️ Swift does not support multiple inheritance with classes, 
// but it achieves similar behavior using protocols, making hybrid inheritance possible using classes + protocols.

 // MARK: - Base class
class BankAccount {
    var holderName: String
    var balance: Double

    init(holderName: String, balance: Double) {
        self.holderName = holderName
        self.balance = balance
    }

    func deposit(_ amount: Double) {
        balance += amount
    }

    func withdraw(_ amount: Double) {
        if amount <= balance {
            balance -= amount
        } else {
            print("Insufficient balance")
        }
    }

    func displayInfo() {
        print("Account Holder: \(holderName), Balance: \(balance)")
    }
}

// MARK: - Protocol (LoanAccount)
protocol LoanAccount {
    var loanAmount: Double { get set }
    func applyLoan(amount: Double)
    func repayLoan(amount: Double)
}

// MARK: - Savings Account
class SavingsAccount: BankAccount {
    var profitRate: Double

    init(holderName: String, balance: Double, profitRate: Double) {
        self.profitRate = profitRate
        super.init(holderName: holderName, balance: balance)
    }

    func applyInterest() {
        let interest = balance * profitRate
        balance += interest
        print("Interest applied: \(interest)")
    }

    override func displayInfo() {
        super.displayInfo()
        print("Interest Rate: \(profitRate * 100)%")
    }
}

// MARK: - Fixed Deposit Account
class FixedDepositAccount: BankAccount {
    var maturityAmount: Double

    init(holderName: String, balance: Double, maturityAmount: Double) {
        self.maturityAmount = maturityAmount
        super.init(holderName: holderName, balance: balance)
    }

    override func displayInfo() {
        super.displayInfo()
        print("Maturity Amount: \(maturityAmount)")
    }
}

// MARK: - Premium Account (Hybrid: Inherits + Protocol)
class PremiumAccount: SavingsAccount, LoanAccount {
    var loanAmount: Double

    init(holderName: String, balance: Double, profitRate: Double, loanAmount: Double) {
        self.loanAmount = loanAmount
        super.init(holderName: holderName, balance: balance, profitRate: profitRate)
    }

    func applyLoan(amount: Double) {
        loanAmount += amount
        print("Loan taken: \(amount), Total loan: \(loanAmount)")
    }

    func repayLoan(amount: Double) {
        if amount <= loanAmount {
            loanAmount -= amount
            print("Repaid: \(amount), Remaining loan: \(loanAmount)")
        } else {
            print("Overpayment attempted")
        }
    }

    override func displayInfo() {
        super.displayInfo()
        print("Loan Amount: \(loanAmount)")
    }
}

// MARK: - Corporate Premium Account (Multilevel Inheritance)
class CorporatePremiumAccount: PremiumAccount {
    var companyName: String

    init(companyName: String, holderName: String, balance: Double, profitRate: Double, loanAmount: Double) {
        self.companyName = companyName
        super.init(holderName: holderName, balance: balance, profitRate: profitRate, loanAmount: loanAmount)
    }

    override func displayInfo() {
        print("Company: \(companyName)")
        super.displayInfo()
    }
}


let account: CorporatePremiumAccount = CorporatePremiumAccount(
    companyName: "Alice Lab Inc.",
    holderName: "Alice",
    balance: 10_000,
    profitRate: 0.05,
    loanAmount: 2000
)

account.deposit(1500)
account.applyInterest()
account.applyLoan(amount: 500)
account.repayLoan(amount: 300)
account.displayInfo()
