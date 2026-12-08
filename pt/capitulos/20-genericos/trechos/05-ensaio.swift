struct Fila<Item> {
    private var itens: [Item] = []

    var vazia: Bool { itens.isEmpty }
    var tamanho: Int { itens.count }

    mutating func entrar(_ item: Item) {
        itens.append(item)
    }

    mutating func proximo() -> Item? {
        vazia ? nil : itens.removeFirst()
    }
}

var nomes = Fila<String>()
nomes.entrar("Amélia")
nomes.entrar("Davi")

print(nomes.proximo() ?? "ninguém")
print(nomes.tamanho)

var senhas = Fila<Int>()
senhas.entrar(86)
print(senhas.proximo() ?? 0)
print(senhas.proximo() ?? 0)
