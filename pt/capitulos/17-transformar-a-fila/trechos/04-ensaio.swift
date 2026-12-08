let chegadas = [
    ("Amélia", 1), ("Davi", 2),
    ("Inês", 1), ("Benedito", 2),
]

let porSala = Dictionary(grouping: chegadas) { $0.1 }

for sala in porSala.keys.sorted() {
    let nomes = (porSala[sala] ?? []).map { $0.0 }
    print(sala, nomes)
}
