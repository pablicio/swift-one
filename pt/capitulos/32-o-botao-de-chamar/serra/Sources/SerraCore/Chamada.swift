extension EstadoFila {
    public var marca: String {
        switch self {
        case .aguardando: " "
        case .chamado: ">"
        case .atendido: "x"
        case .ausente: "-"
        }
    }
}

extension Fila {
    public func textoDaChamada() -> String {
        pacientes.enumerated().map { indice, paciente in
            let ordem = indice + 1
            let numero = ordem < 10
                ? " \(ordem)" : "\(ordem)"
            return "\(paciente.estado.marca) \(numero). "
                + paciente.nome
        }
        .joined(separator: "\n")
    }

    public var semTelefone: [String] {
        pacientes
            .filter { $0.telefone == nil }
            .map(\.nome)
    }
}
