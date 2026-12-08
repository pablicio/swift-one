import SerraCore

struct Linha: Identifiable {
    let id: Int
    let paciente: Paciente
}

extension Fila {
    var linhas: [Linha] {
        pacientes.enumerated().map { indice, paciente in
            Linha(id: indice + 1, paciente: paciente)
        }
    }
}
