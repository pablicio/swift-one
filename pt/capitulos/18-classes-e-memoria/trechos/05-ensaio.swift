final class Sala {
    var painel: Tela?
    deinit { print("sala liberada") }
}

final class Tela {
    weak var sala: Sala?
    deinit { print("tela liberada") }
}

let tela = Tela()

do {
    let sala = Sala()
    sala.painel = tela
    tela.sala = sala
    print(tela.sala == nil)
}

print(tela.sala == nil)
