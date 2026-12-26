struct Product {
    var name: String
    var price: Double
    var discountRate: Double?

    var finalPrice: Double {
        price * (1 - (discountRate ?? 0))
    }
}

class Cart {
    private(set) var products: [Product] = []

    func add(_ product: Product) {
        products.append(product)
    }

    var total: Double {
        products.reduce(0) { $0 + $1.finalPrice }
    }

    func find(name: String) -> Product? {
        products.first { $0.name == name }
    }

    func filter(where predicate: (Product) -> Bool) -> [Product] {
        products.filter(predicate)
    }
}

let cart = Cart()
cart.add(Product(name: "Klavye", price: 1000, discountRate: 0.10))
cart.add(Product(name: "Mouse", price: 500))
cart.add(Product(name: "Monitör", price: 5000, discountRate: 0.20))
print(cart.total)   // 5400.0

// Kamera araması: ! kullanmadan
if let found = cart.find(name: "Kamera") {
    print(found.name)
} else {
    print("Bulunamadı")
}

// finalPrice > 800
let expensive = cart.filter { $0.finalPrice > 800 }
print(expensive.map(\.name))   // ["Klavye", "Monitör"]

// Referans vs değer
let sameCart = cart
sameCart.add(Product(name: "Kablo", price: 100, discountRate: 0.50))
print(cart.total)   // 5450.0 → class: aynı nesne

let original = Product(name: "Kulaklık", price: 800)
var copy = original
copy.price = 1200
print(original.price, copy.price)   // 800.0 1200.0 → struct: kopya
// cart.total'ı yalnızca sameCart etkiler, çünkü Cart class'tır
// (referans paylaşılır). Product struct olduğu için kopya
// değiştirilince orijinali ve sepeti etkilemez.
