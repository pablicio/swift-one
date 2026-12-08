func contar(
    _ nomes: [String]
) -> (total: Int, vazios: Int) {
    var vazios = 0
    for nome in nomes where nome.isEmpty {
        vazios += 1
    }
    return (nomes.count, vazios)
}

let resultado = contar(["Davi", "", "Inês"])
print(resultado.total, resultado.vazios)
