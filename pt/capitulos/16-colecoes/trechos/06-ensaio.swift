var telefones = ["Davi": "0243"]

telefones["Inês"] = "0198"
telefones["Davi"] = nil

print(telefones["Inês"] ?? "?")
print(telefones["Davi"] ?? "sem registro")
print(telefones.count)
print(telefones["Zé", default: "padrão"])

var chamadas: [String: Int] = [:]
chamadas["Davi", default: 0] += 1
chamadas["Davi", default: 0] += 1
print(chamadas["Davi"] ?? 0)
