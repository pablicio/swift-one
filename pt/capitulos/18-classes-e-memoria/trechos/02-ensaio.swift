class Aviso {
    func texto() -> String { "aviso" }
}

final class AvisoDeSala: Aviso {
    let sala: Int

    init(sala: Int) {
        self.sala = sala
        super.init()
    }

    override func texto() -> String {
        super.texto() + " da sala \(sala)"
    }
}

let lista: [Aviso] = [Aviso(), AvisoDeSala(sala: 2)]

for aviso in lista {
    print(aviso.texto())
}
