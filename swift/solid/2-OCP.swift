// Open/Closed Principle (OCP)

// Software should be open for extension, but closed for modification.

// This means that you should be able to add new functionality to a class or module without 
// changing its existing code. 
// Adhering to this principle helps in building a system that is robust, maintainable, and scalable.


import Foundation


/*
function processPayment(paymentType: string, amount: number): void {
  if (paymentType === 'creditCard') {
    // Process credit card payment
  } else if (paymentType === 'cashOn') {
    // Process cashOn payment
  }
  // More payment types...
}
// Breakdown OCP
*/


protocol PaymentProcessorable {
    func processPayment(amount: Double)
}

class CashOnDelivery: PaymentProcessorable {
    func processPayment(amount: Double) {
        print("COD payment")
    }
}
 

class DebitPayment: PaymentProcessorable {
    func processPayment(amount: Double) {
        print("Debit payment")
    }
}


class CreditPayment: PaymentProcessorable {
    func processPayment(amount: Double) {
        print("Credit payment")
    }
}

var payment: PaymentProcessorable = CreditPayment()
payment.processPayment(amount: 100)

payment = DebitPayment()
payment.processPayment(amount: 110)
