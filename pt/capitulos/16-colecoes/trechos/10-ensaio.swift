let nomes = ["Davi", "Inês", "Davi", "Amélia"]
var vistos = Set<String>()
var unicos: [String] = []

for nome in nomes where vistos.insert(nome).inserted {
    unicos.append(nome)
}

print(unicos)
