import Foundation
import SwiftUI

enum DependencyRegistrationType{
    case singleton(AnyObject)
    case clouser(() -> Any)
}

enum DependencyResolvingType{
    case singleton 
    case clouser
}

final class DependencyContainer {
    static let shared = DependencyContainer()
    

    private var singletonServices: [ObjectIdentifier: AnyObject] = [:]
    private var clouserServices: [ObjectIdentifier: () -> Any] = [:]
    
    private let dependencyAccessQueue = DispatchQueue (label: "com.dependency.container.queue", attributes: .concurrent)
    
    private init() {}

    func register(type: DependencyRegistrationType, for interface: Any.Type) {
        dependencyAccessQueue.sync(flags: .barrier) {
            switch type {
            case .singleton (let instance):
                singletonServices[ObjectIdentifier(interface)] = instance
            case .clouser (let factory): 
                clouserServices[ObjectIdentifier(interface)] = factory
            }
        }
    }

    func resolve<T>(type: DependencyResolvingType, for interface: T.Type) -> T {
        var value: T!
        dependencyAccessQueue.sync {
            switch type {
                case .singleton:
                    guard let resolvedSingleton = singletonServices[ObjectIdentifier(interface)] as? T else {
                        fatalError("There was no instance registration for \(interface)")
                    }
                    value = resolvedSingleton
                case .clouser: 
                    guard let resolvedFactory = clouserServices[ObjectIdentifier(interface)]?() as? T else {
                        fatalError("There was no instance registration for \(interface)")
                    }
                    value = resolvedFactory
            }
        }

        return value
    }
}


enum PaymentType {
    case visa
    case masterCard
}

final class PaymentFactory {
    func create(type: PaymentType) -> PaymentProcessing {
        switch type {
        case .visa:
            return VisaCardProcessor()
        case .masterCard:
            return MasterCardProcessor()
        }
    }
}

let paymentFactory = PaymentFactory()
DependencyContainer.shared.register(type: .singleton(paymentFactory), for: PaymentFactory.self)


protocol PaymentProcessing {
    func pay(amount: Double)
}


final class VisaCardProcessor: PaymentProcessing {
    func pay(amount: Double) {
        print("Paid \(amount) with Visa")
    }
}

final class MasterCardProcessor: PaymentProcessing {
    func pay(amount: Double) {
        print("Paid \(amount) with MasterCard")
    }
}



let resolvedPaymentFactory = DependencyContainer.shared.resolve(type: .singleton, for: PaymentFactory.self)

let visaPayment = resolvedPaymentFactory.create(type: .visa)
visaPayment.pay(amount: 100.0)

let masterCardPayment = resolvedPaymentFactory.create(type: .masterCard)
masterCardPayment.pay(amount: 200.0)


let processor: PaymentProcessing = resolvedPaymentFactory.create(type: .visa)
processor.pay(amount: 100)
