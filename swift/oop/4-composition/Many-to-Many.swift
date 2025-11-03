// Composition is a form of association where the child’s lifecycle is dependent on the parent’s lifecycle. 
// If the parent object is destroyed, the child objects are also destroyed. 
// This implies a strong relationship and ownership.

// Relationship “part-of”.



import Foundation

// Product class
class Product {
    let name: String
    let price: Double
    private var orderItems: [OrderItem] = []

    init(name: String, price: Double) {
        self.name = name
        self.price = price
    }

    func addOrderItem(_ item: OrderItem) {
        if !orderItems.contains(where: { $0 === item }) {
            orderItems.append(item)
        }
    }

    func getOrders() -> [Order] {
        return orderItems.map { $0.getOrder() }
    }
}

// Order class
class Order {
    let orderNumber: String
    private var orderItems: [OrderItem] = []

    init(orderNumber: String) {
        self.orderNumber = orderNumber
    }

    func addOrderItem(_ item: OrderItem) {
        orderItems.append(item)
        item.getProduct().addOrderItem(item)
    }

    func getProducts() -> [Product] {
        return orderItems.map { $0.getProduct() }
    }

    func getOrderItems() -> [OrderItem] {
        return orderItems
    }
}

// Intermediate: OrderItem (many-to-many link with extra data)
class OrderItem {
    private let product: Product
    private let order: Order
    private let quantity: Int

    init(product: Product, order: Order, quantity: Int) {
        self.product = product
        self.order = order
        self.quantity = quantity
    }

    func getProduct() -> Product {
        return product
    }

    func getOrder() -> Order {
        return order
    }

    func getQuantity() -> Int {
        return quantity
    }
}


let laptop: Product = Product(name: "Laptop", price: 1000)
let phone: Product = Product(name: "Phone", price: 500)

let order1: Order = Order(orderNumber: "ORD001")
let order2: Order = Order(orderNumber: "ORD002")

let item1: OrderItem = OrderItem(product: laptop, order: order1, quantity: 1)
let item2: OrderItem = OrderItem(product: phone, order: order1, quantity: 2)
let item3: OrderItem = OrderItem(product: laptop, order: order2, quantity: 1)

order1.addOrderItem(item1)
order1.addOrderItem(item2)
order2.addOrderItem(item3)

print("Orders containing Laptop:")
for order: Order in laptop.getOrders() {
    print("- \(order.orderNumber)")
}

print("\nProducts in order1:")
for product: Product in order1.getProducts() {
    print("- \(product.name)")
}
