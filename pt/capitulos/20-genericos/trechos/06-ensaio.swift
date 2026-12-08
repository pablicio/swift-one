struct Fila<Item> {
    var itens: [Item]
}

extension Fila where Item == String {
    var texto: String {
        itens.joined(separator: ", ")
    }
}

extension Fila where Item: Numeric {
    var soma: Item {
        itens.reduce(0, +)
    }
}

print(Fila(itens: ["Davi", "Inês"]).texto)
print(Fila(itens: [1, 2, 3]).soma)
