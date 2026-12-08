func aplicar(
    _ nomes: [String],
    regra: (String) -> String
) -> [String] {
    var saida: [String] = []
    for nome in nomes {
        saida.append(regra(nome))
    }
    return saida
}

let nomes = ["amélia", "davi"]

print(aplicar(nomes) { $0.uppercased() })
print(aplicar(nomes) { "\($0), pode vir." })
