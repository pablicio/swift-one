let telefone: String? = "0243"
let ausente: String? = nil
let texto: String? = "86"

print(telefone.map { $0.count } as Any)
print(ausente.map { $0.count } as Any)

print(texto.map { Int($0) } as Any)
print(texto.flatMap { Int($0) } as Any)
