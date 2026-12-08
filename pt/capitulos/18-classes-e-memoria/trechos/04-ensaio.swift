final class Sala {
    let nome: String
    var painel: Tela?

    init(nome: String) { self.nome = nome }
    deinit { print("sala liberada") }
}

final class Tela {
    var sala: Sala?

    deinit { print("tela liberada") }
}

do {
    let sala = Sala(nome: "1")
    let tela = Tela()

    sala.painel = tela
    tela.sala = sala
}

print("fim")
