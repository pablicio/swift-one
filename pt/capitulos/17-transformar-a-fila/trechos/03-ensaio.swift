let manhas = [340_000, 340_000]

let total = manhas.reduce(0) { soma, valor in
    soma + valor
}

print(total)
print(manhas.reduce(0, +))

let porInicial = ["Davi", "Dora", "Inês"]
    .reduce(into: [Character: Int]()) { contagem, nome in
        if let letra = nome.first {
            contagem[letra, default: 0] += 1
        }
    }

print(porInicial["D"] ?? 0, porInicial["I"] ?? 0)
