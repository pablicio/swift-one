protocol Som {
    func tocar() -> String
}

struct Sino: Som {
    func tocar() -> String { "dim" }
}

struct Voz: Som {
    func tocar() -> String { "Davi!" }
}

func padrao() -> some Som { Sino() }

let sons: [any Som] = [Sino(), Voz()]

print(padrao().tocar())
print(sons.map { $0.tocar() })
