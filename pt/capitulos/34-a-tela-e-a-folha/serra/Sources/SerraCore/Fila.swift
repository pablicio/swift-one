public struct Fila: Equatable, Codable, Sendable {
    public private(set) var pacientes: [Paciente] = []

    public init(pacientes: [Paciente] = []) {
        self.pacientes = pacientes
    }

    public var nomes: [String] {
        pacientes.map(\.nome)
    }

    public mutating func chegar(_ paciente: Paciente) {
        pacientes.append(paciente)
    }

    public var chamado: Paciente? {
        pacientes.first { $0.estado == .chamado }
    }

    public var temQuemChamar: Bool {
        pacientes.contains { $0.estado == .aguardando }
    }

    public mutating func concluirAtendimento() {
        for i in pacientes.indices
        where pacientes[i].estado == .chamado {
            pacientes[i].estado = .atendido
        }
    }

    @discardableResult
    public mutating func chamarProximo() -> Paciente? {
        concluirAtendimento()
        guard let i = pacientes.firstIndex(where: {
            $0.estado == .aguardando
        }) else {
            return nil
        }
        pacientes[i].estado = .chamado
        return pacientes[i]
    }
}
