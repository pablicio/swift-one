let nomes = ["Amélia", "Davi"]
let salas = [1, 2, 3]

for (nome, sala) in zip(nomes, salas) {
    print(nome, sala)
}

let linhas = nomes.enumerated().map { i, nome in
    "\(i + 1). \(nome)"
}

print(linhas.joined(separator: "\n"))
print([[1, 2], [3]].flatMap { $0 })
