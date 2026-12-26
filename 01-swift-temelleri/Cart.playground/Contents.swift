struct Product{
    var name: String
    var price: Int
    var discountRate: Double?
    var finalPrice: Double {
        Double(price) * ( 1 - (discountRate ?? 0))
    }
}


class Cart {
    private var products: [Product] = []
    
    func add(_ product: Product){
        products.append(product);
    }
    
    func total() -> Double {
        products.reduce(0) { $0 + $1.finalPrice }
    }
    
    func find(_name: String)->Product?{
       return products.first(where: { $0.name.contains(_name) })
    }
    
    func find(_ name: String)->Product?{
       return products.first(where: { $0.name.contains(name) })
    }
    
    func find(name: String)->Product?{
       return products.first(where: { $0.name.contains(name) })
    }
    
    func find(search name: String)->Product?{
       return products.first(where: { $0.name.contains(name) })
    }
    
    func filter(where: @escaping (String)->Void){
        
    }
}

var product_1 = Product(name: "Klavye", price: 1000, discountRate: 0.10)
var product_2 = Product(name: "Mouse", price: 500)
var product_3 = Product(name: "Monitör", price: 5000, discountRate: 0.20)
var product_4 = Product(name: "cable", price: 100, discountRate: 0.50)

var cart_1 = Cart()
cart_1.add(product_1)
cart_1.add(product_2)
cart_1.add(product_3)

print(product_1.finalPrice)
print(product_2.finalPrice)
print(product_3.finalPrice)

print(cart_1.total())
var search_product=cart_1.find(name: "Kamera")
print(search_product ?? "Bulunamadı")

cart_1.find(_name: "asd")
cart_1.find("asd")
cart_1.find(name: "asd")
cart_1.find(search: "asd")
// filtrelemeyi yapamadım

let cart_2 = cart_1

cart_2.add(product_4)

// cart_1 total de cart_2 ye ekelenleri alıyor çünkü cart_2 = cart_1 yaptık ve referans kaldı
print(cart_1.total())
