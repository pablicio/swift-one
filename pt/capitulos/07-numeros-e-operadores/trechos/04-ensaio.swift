let porManha = 340_000
let manhas = 2
let total = porManha * manhas

let reais = total / 100
let centavos = total % 100

print(total)
print("R$ \(reais),\(centavos < 10 ? "0" : "")\(centavos)")
