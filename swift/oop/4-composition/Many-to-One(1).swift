// Composition is a form of association where the child’s lifecycle is dependent on the parent’s lifecycle. 
// If the parent object is destroyed, the child objects are also destroyed. 
// This implies a strong relationship and ownership.

// Relationship “part-of”.


import Foundation


// Many OrderItems → one Order

class Product {
    private var name: String
    private var price: Double

    init(name: String, price: Double) {
        self.name = name
        self.price = price
    }

    func getName() -> String {
        return name
    }

    func getPrice() -> Double {
        return price
    }
}

// MARK: - Order class
class Order {
    private var orderNumber: String

    init(orderNumber: String) {
        self.orderNumber = orderNumber
    }

    func getOrderNumber() -> String {
        return orderNumber
    }
}

// MARK: - OrderItem class with many-to-one to Order
class OrderItem {
    private var product: Product
    private var quantity: Int
    private var order: Order  // many-to-one: each OrderItem refers to one Order

    init(product: Product, quantity: Int, order: Order) {
        self.product = product
        self.quantity = quantity
        self.order = order
    }

    func getProduct() -> Product {
        return product
    }

    func getQuantity() -> Int {
        return quantity
    }

    func getOrder() -> Order {
        return order
    }
}



let order: Order = Order(orderNumber: "ORDER001")

let laptop: Product = Product(name: "Laptop", price: 999.99)
let phone: Product = Product(name: "Smartphone", price: 499.99)

let laptopItem: OrderItem = OrderItem(product: laptop, quantity: 2, order: order)
let phoneItem: OrderItem = OrderItem(product: phone, quantity: 1, order: order)

print("Laptop item is part of order: \(laptopItem.getOrder().getOrderNumber())")
print("Phone item is part of order: \(phoneItem.getOrder().getOrderNumber())")


