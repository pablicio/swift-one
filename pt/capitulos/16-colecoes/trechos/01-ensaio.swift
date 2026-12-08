var fila = ["Amélia", "Davi"]

fila.append("Inês")
fila.insert("Benedito", at: 1)

print(fila)
print(fila.count, fila.isEmpty)
print(fila[0], fila[fila.count - 1])

let saiu = fila.remove(at: 1)
print(saiu, fila)
print(fila.first ?? "ninguém")
print(fila.contains("Davi"))
print(fila.firstIndex(of: "Inês") ?? -1)
