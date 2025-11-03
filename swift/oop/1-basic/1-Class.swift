//  It defines the structure and behavior that the objects created from the class will have.
//  It represents the set of properties or methods that are common to all objects of one type
//  A class is like a blueprint for an object


// There were so many init methods—init, required init, convenience init, and super init.

// The standard `init` in Swift—it’s the default way to set up an object with all the necessary details.

// The `required init` in Swift is similar. 
// If a class has a required init, any subclass must implement it, ensuring certain initialization steps are always followed.

// The 'convenience init' a secondary initializer that provides a shortcut,
// often filling in default values or calling another initializer to do most of the work.

// The `super init` is like making sure that the sub branch’s special steps come after the main branch’s steps.

// source: https://medium.com/@harshaag99/understanding-init-required-init-convenience-init-and-super-init-in-swift-simplifying-what-aa6976a6bd83#:~:text=required%20init%20%3A%20The%20Must%2DHave%20Initializer&text=The%20required%20init%20in%20Swift,initialization%20steps%20are%20always%20followed.&text=In%20this%20case%2C%20SavingsAccount%20inherits,to%20implement%20the%20required%20init%20.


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

class Account {
    var id: String
    
    required init(id: String) {
        self.id = id
    }
}

class SavingsAccount: Account {
    var interestRate: Double
    
    init(id: String, interestRate: Double) {
        self.interestRate = interestRate
        super.init(id: id)
    }

    required init(id: String) {
        fatalError("init(id:) has not been implemented")
    }
}


class BankAccountConvenience{
    var name: String
    var balance: Double
    
    init(name: String, balance: Double) {
        self.name = name
        self.balance = balance
    }
    
    convenience init(name: String) {
        self.init(name: name, balance: 0.0)
    }

    func deposit(_ amount: Double) {
        balance += amount
    }

    func getBalance() -> Double {
        return balance
    }
}
