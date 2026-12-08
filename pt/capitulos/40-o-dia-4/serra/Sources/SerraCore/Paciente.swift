public enum EstadoFila: String, Codable, Sendable,
    CaseIterable {
    case aguardando, chamado, atendido, ausente
}

public struct Paciente: Equatable, Codable, Sendable {
    public let nome: String
    public let telefone: String?
    public var estado: EstadoFila

    public init(
        nome: String,
        telefone: String?,
        estado: EstadoFila = .aguardando
    ) {
        self.nome = nome
        self.telefone = telefone
        self.estado = estado
    }

    public var contato: String {
        guard let telefone else { return "sem telefone" }
        return telefone.isEmpty ? "em branco" : telefone
    }
}
