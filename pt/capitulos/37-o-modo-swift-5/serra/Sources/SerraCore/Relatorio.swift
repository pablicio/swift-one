extension Divergencia: CustomStringConvertible {
    public var description: String {
        switch self {
        case let .nomeDiferente(p, tela, papel):
            "Posição \(p): a tela diz \(tela), "
                + "o papel diz \(papel)."
        case let .faltaNaTela(p, papel):
            "Posição \(p): \(papel) está só no papel."
        case let .faltaNoPapel(p, tela):
            "Posição \(p): \(tela) está só na tela."
        }
    }
}

extension Fila {
    public func relatorio(papel: [String]) -> String {
        let lista = comparar(papel: papel)
        guard lista.isEmpty == false else {
            return "Papel e tela conferem."
        }
        return lista
            .map(\.description)
            .joined(separator: "\n")
    }
}
