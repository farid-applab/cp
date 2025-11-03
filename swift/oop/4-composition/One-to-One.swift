// Composition is a form of association where the child’s lifecycle is dependent on the parent’s lifecycle. 
// If the parent object is destroyed, the child objects are also destroyed. 
// This implies a strong relationship and ownership.

// Relationship “part-of”.


import Foundation

// Product class (the part in the composition) 
class Product {
    var name: String
    var price: Double
    
    init(name: String, price: Double) {
        self.name = name
        self.price = price
    }
}

// OrderItem class (the whole in composition) 

class OrderItem {
    var product: Product  
    
    init(product: Product) {
        self.product = product
    }
    
    deinit {
        print("OrderItem is being deallocated.")
    }
}

// Example usage:
func createOrder() {
    let product: Product = Product(name: "Laptop", price: 1200.0)
    let orderItem: OrderItem = OrderItem(product: product)
    print( orderItem.product.name)
    // `product` is shared by `orderItem` but not owned by it
}

createOrder()  // When the function scope ends, only `orderItem` is deallocated, but `product` may persist.
