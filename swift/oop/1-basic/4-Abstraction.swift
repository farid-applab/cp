// 
// Hides implementation details, showing only essential features.
// Abstraction means displaying only essential information and ignoring the other details. 
// Hides complexity, shows only behavior.


protocol Account {
    var name: String { get set }
    func deposit(_ amount: Double)
    func withdraw(_ amount: Double) -> Bool
    func getBalance() -> Double
}


class BankAccount: Account {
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


func printAccountInfo(account: Account) {
    print("Account Holder: \(account.name)")
    print("Current Balance: \(account.getBalance())")
}

let myAccount: Account = BankAccount(name: "Alice", balance: 1000)
myAccount.deposit(500)
printAccountInfo(account: myAccount)

// Here, the caller (printAccountInfo) doesn’t know whether it’s a BankAccount, SavingsAccount, etc.
// It only knows the interface (Account), which is abstraction in practice.