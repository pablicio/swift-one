let nome = "Amélia"

let inicio = nome.startIndex
let terceiro = nome.index(inicio, offsetBy: 2)

print(nome[inicio])
print(nome[terceiro])
print(nome[inicio...terceiro])
print(nome.prefix(3))
print(nome.suffix(2))
print(nome.dropFirst(2))
