final class Rotina {
    var nome = "chamada"
    var acao: (() -> Void)?

    func preparar() {
        acao = { [weak self] in
            print(self?.nome ?? "já liberada")
        }
    }

    deinit { print("rotina liberada") }
}

var rotina: Rotina? = Rotina()
rotina?.preparar()
let guardada = rotina?.acao

guardada?()
rotina = nil
guardada?()
