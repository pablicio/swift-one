final class Conexao {
    let nome: String

    init(nome: String) {
        self.nome = nome
        print("abriu \(nome)")
    }

    deinit {
        print("fechou \(nome)")
    }
}

do {
    let a = Conexao(nome: "recepção")
    let b = a
    print(b.nome)
}

print("fora do bloco")
