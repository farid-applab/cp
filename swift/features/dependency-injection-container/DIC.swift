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


protocol SingletonDependencyProtocol: AnyObject {
    func testSingleton()    
}

final class SingletonDependency: SingletonDependencyProtocol {
    func testSingleton() {
        print("testSingleton here")
    }
}


protocol ClouserDependencyProtocol: AnyObject {
    func testClousure()
}

final class ClouserDependency : ClouserDependencyProtocol {
    func testClousure() {
        print("testClousure here")
    }
}


let mySingleton = SingletonDependency()
DependencyContainer.shared.register(type: .singleton(mySingleton), for: SingletonDependency.self)
let resolvedMySingleton = DependencyContainer.shared.resolve(type: .singleton, for: SingletonDependency.self)

print("mySingleton: \(mySingleton) || resolvedMySingleton: \(resolvedMySingleton) | is Equal: \(mySingleton === resolvedMySingleton)")


let myInstanceProvidingClouser: () -> ClouserDependencyProtocol = {
    return ClouserDependency()
}

DependencyContainer.shared.register(type: .clouser(myInstanceProvidingClouser), for: ClouserDependencyProtocol.self)
let resolvedMyClouser: ClouserDependencyProtocol = DependencyContainer.shared.resolve(type: .clouser, for: ClouserDependencyProtocol.self)

print("myInstanceProvidingClouser: \(myInstanceProvidingClouser())) | resolvedMyClouser: \(resolvedMyClouser) | is equal: \( myInstanceProvidingClouser() === resolvedMyClouser)")



/*
print("auto-injection")
// auto-injection
@propertyWrapper
struct Inject<T> {
    var wrappedValue: T {
        DependencyContainer.shared.resolve(type: .singleton, for: T.self)
    }

    init() {
        print("im Inject: ")
    }
}


@propertyWrapper
struct InjectNew<T> {
    var wrappedValue: T {
        DependencyContainer.shared.resolve(type: .clouser, for: T.self)
    }

    init() {}
}

final class AutoInjectedExample {
    @Inject var singleton: SingletonDependencyProtocol
    @InjectNew var clouser: ClouserDependencyProtocol

    func test() {
        singleton.testSingleton()
        clouser.testClousure()
    }
}

let autoInjectedExample = AutoInjectedExample()
autoInjectedExample.test()
*/