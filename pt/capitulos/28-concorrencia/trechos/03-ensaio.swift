func tamanho(_ nome: String) async -> (String, Int) {
    try? await Task.sleep(for: .milliseconds(5))
    return (nome, nome.count)
}

let nomes = ["Amélia", "Davi", "Inês"]

let resultado = await withTaskGroup(
    of: (String, Int).self
) { grupo in
    for nome in nomes {
        grupo.addTask { await tamanho(nome) }
    }

    var saida: [String: Int] = [:]
    for await (nome, n) in grupo {
        saida[nome] = n
    }
    return saida
}

for nome in nomes {
    print(nome, resultado[nome] ?? 0)
}
