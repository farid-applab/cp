import Foundation

// Customer (1) ────▶ (many) Order
// Order    (1) ────▶ (many) OrderItem
// OrderItem (1) ────▶ (1) Product  ← This is one-to-one (composition/aggregation)

// Product class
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

// OrderItem class
class OrderItem {
    private var product: Product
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

// Order class
class Order {
    private var orderItems: [OrderItem]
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
        var total: Double = 0.0
        for orderItem: OrderItem in orderItems {
            total += orderItem.getProduct().getPrice() * Double(orderItem.getQuantity())
        }
        return total
    }
}

// Customer class
class Customer {
    private var name: String
    private var orders: [Order]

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

// Example usage:
func main() {
    let laptop: Product = Product(name: "Laptop", price: 999.99)
    let phone: Product = Product(name: "Smartphone", price: 499.99)

    let laptopItem: OrderItem = OrderItem(product: laptop, quantity: 2)
    let phoneItem: OrderItem = OrderItem(product: phone, quantity: 1)

    let firstOrder = Order(orderNumber: "ORDER001")
    firstOrder.addOrderItem(laptopItem)
    firstOrder.addOrderItem(phoneItem)

    let fernando: Customer = Customer(name: "Fernando Salas")
    fernando.placeOrder(firstOrder)

    print("Customer: \(fernando.getName())")
    for order: Order in fernando.getOrders() {
        print("Order Number: \(order.getOrderNumber())")
        for orderItem: OrderItem in order.getOrderItems() {
            let product: Product = orderItem.getProduct()
            print("Product: \(product.getName())")
            print("Quantity: \(orderItem.getQuantity())")
            print("Price: $\(product.getPrice())")
        }
        print("Total Price: $\(order.calculateTotal())")
    }
}

main()
