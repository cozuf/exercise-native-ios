// 1. Variables
let appName = "Notlar"        // tip çıkarımı: String
var count = 0                 // Int
var price: Double = 49.9

count += 1
let total = price * Double(count)     // otomatik Int → Double dönüşümü yok
let message = "\(appName): \(total)"  // template literal karşılığı
// -------------------------

// 2. Optional
var nickname: String? = nil

let length = nickname?.count          // Int?
let display = nickname ?? "Misafir"   // ?? aynı

if let nickname {                     // bu blokta tipi String
    print(nickname.count)
}

func greet(_ name: String?) {         // _ : çağırırken etiket yazılmaz
    guard let name else { return }    // early return
    print("Merhaba \(name)")
}
// -------------------------


// 3. Struct and Class
struct User {
    var name: String          // init otomatik gelir
}

class Session {
    var token: String
    init(token: String) {     // init'i sen yazarsın
        self.token = token
    }
}

var a = User(name: "Ada")
var b = a
b.name = "Can"                // a.name hâlâ "Ada"

let s1 = Session(token: "x")
let s2 = s1
s2.token = "y"                // s1.token da "y"
// -------------------------


// 4. Closure
let nums = [1, 2, 3, 4]

let doubled = nums.map { (n: Int) -> Int in return n * 2 }  // uzun hali
let evens = nums.filter { $0 % 2 == 0 }                     // kısa hali
let sum = nums.reduce(0) { $0 + $1 }                        // trailing closure

func load(completion: @escaping (String) -> Void) {
    // @escaping: closure, fonksiyon döndükten sonra da çağrılabilir
}
// -------------------------
