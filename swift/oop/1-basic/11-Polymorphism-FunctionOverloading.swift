// Method/Function Overloading is Compile-Time Polymorphism (Static Polymorphism).

class Log {
    func printMessage(_ msg: String) {
        print("Message: \(msg)")
    }
    func printMessage(_ number: Int) {
        print("Number: \(number)")
    }
}

let log: Log = Log()
log.printMessage("Hello, World")
log.printMessage(500)
