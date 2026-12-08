struct Chegada: Hashable, Comparable,
    CustomStringConvertible {
    let ordem: Int
    let nome: String

    static func < (a: Chegada, b: Chegada) -> Bool {
        a.ordem < b.ordem
    }

    var description: String { "\(ordem). \(nome)" }
}

let a = Chegada(ordem: 2, nome: "Davi")
let b = Chegada(ordem: 1, nome: "Inês")

print([a, b].sorted())
print(Set([a, a, b]).count)
print(a)
print(a > b)
