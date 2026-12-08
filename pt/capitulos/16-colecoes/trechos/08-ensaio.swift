var vistos: Set<String> = ["Davi", "Inês"]

print(vistos.insert("Davi").inserted)
print(vistos.insert("Amélia").inserted)
print(vistos.contains("Inês"))

let manha: Set = ["Davi", "Inês"]
let tarde: Set = ["Inês", "Ana"]

print(manha.intersection(tarde))
print(manha.union(tarde).count)
print(manha.subtracting(tarde))
