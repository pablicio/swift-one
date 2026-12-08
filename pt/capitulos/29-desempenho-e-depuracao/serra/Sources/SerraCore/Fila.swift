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
}
