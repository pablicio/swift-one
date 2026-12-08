protocol Rotulado {
    var nome: String { get }
}

extension Rotulado {
    var chamada: String { "\(nome), pode vir." }
}

struct Paciente: Rotulado {
    let nome: String
}

struct Acompanhante: Rotulado {
    let nome: String
    var chamada: String { "\(nome), aguarde." }
}

print(Paciente(nome: "Davi").chamada)
print(Acompanhante(nome: "Inês").chamada)
