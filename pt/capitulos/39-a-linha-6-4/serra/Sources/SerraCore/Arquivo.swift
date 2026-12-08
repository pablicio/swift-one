import Foundation

extension Fila {
    public func salvar(em caminho: String) throws {
        let codificador = JSONEncoder()
        codificador.outputFormatting = [
            .prettyPrinted, .sortedKeys,
        ]
        let dados = try codificador.encode(self)
        try dados.write(
            to: URL(fileURLWithPath: caminho),
            options: .atomic
        )
    }

    public static func abrir(
        de caminho: String
    ) throws -> Fila {
        let dados = try Data(
            contentsOf: URL(fileURLWithPath: caminho)
        )
        return try JSONDecoder().decode(
            Fila.self,
            from: dados
        )
    }
}
