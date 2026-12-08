struct Contagem: Sequence, IteratorProtocol {
    var atual: Int

    mutating func next() -> Int? {
        guard atual > 0 else { return nil }
        defer { atual -= 1 }
        return atual
    }
}

for n in Contagem(atual: 3) {
    print(n)
}

print(Contagem(atual: 3).map { $0 * 2 })
