// Composition is a form of association where the child’s lifecycle is dependent on the parent’s lifecycle. 
// If the parent object is destroyed, the child objects are also destroyed. 
// This implies a strong relationship and ownership.

// Relationship “part-of”.

import Foundation

// MARK: - Product class (Shared resource, aggregation)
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

// MARK: - OrderItem class (1-to-1 with Product)
class OrderItem {
    private var product: Product  // Each OrderItem has exactly one Product (aggregation)
    private var quantity: Int

    init(product: Product, quantity: Int) {
        self.product = product
        self.quantity = quantity
    }

    func getProduct() -> Product {
        return product
    }

    func getQuantity() -> Int {
        return quantity
    }
}

// MARK: - Order class (1-to-many with OrderItem)
class Order {
    private var orderItems: [OrderItem]  // One-to-many: an Order has many OrderItems
    private var orderNumber: String

    init(orderNumber: String) {
        self.orderNumber = orderNumber
        self.orderItems = []
    }

    func getOrderNumber() -> String {
        return orderNumber
    }

    func addOrderItem(_ orderItem: OrderItem) {
        orderItems.append(orderItem)
    }

    func getOrderItems() -> [OrderItem] {
        return orderItems
    }

    func calculateTotal() -> Double {
        return orderItems.reduce(0.0) {
            $0 + $1.getProduct().getPrice() * Double($1.getQuantity())
        }
    }
}

// MARK: - Customer class (1-to-many with Order)
class Customer {
    private var name: String
    private var orders: [Order]  // One-to-many: a Customer can place many Orders

    init(name: String) {
        self.name = name
        self.orders = []
    }

    func getName() -> String {
        return name
    }

    func placeOrder(_ order: Order) {
        orders.append(order)
    }

    func getOrders() -> [Order] {
        return orders
    }
}

// MARK: - Example Usage
func main() {
    let laptop: Product = Product(name: "Laptop", price: 999.99)
    let phone: Product = Product(name: "Smartphone", price: 499.99)

    let laptopItem: OrderItem = OrderItem(product: laptop, quantity: 2)
    let phoneItem: OrderItem = OrderItem(product: phone, quantity: 1)

    let firstOrder: Order = Order(orderNumber: "ORDER001")
    firstOrder.addOrderItem(laptopItem)
    firstOrder.addOrderItem(phoneItem)

    let fernando: Customer = Customer(name: "Fernando Salas")
    fernando.placeOrder(firstOrder)

    print("Customer: \(fernando.getName())")
    for order: Order in fernando.getOrders() {
        print("Order Number: \(order.getOrderNumber())")
        for item: OrderItem in order.getOrderItems() {
            print("Product: \(item.getProduct().getName())")
            print("Quantity: \(item.getQuantity())")
            print("Price: $\(item.getProduct().getPrice())")
        }
        print("Total Price: $\(order.calculateTotal())")
    }
}

main()
