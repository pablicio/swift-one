var fila = ["Amélia", "", "Davi", ""]

fila.removeAll { $0.isEmpty }
print(fila)

for (i, nome) in fila.enumerated() {
    print("\(i + 1). \(nome)")
}

print(fila.reversed() as [String])
