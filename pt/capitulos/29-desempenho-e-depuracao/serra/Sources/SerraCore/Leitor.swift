import Foundation

public enum ErroDeArquivo: Error, Equatable,
    CustomStringConvertible {
    case naoAbriu(caminho: String)

    public var description: String {
        switch self {
        case .naoAbriu(let caminho):
            "Não consegui abrir \(caminho)."
        }
    }
}

public struct Leitura: Equatable, Sendable {
    public let fila: Fila
    public let rejeitadas: [String]
}

public enum Leitor {
    public static func paciente(
        de linha: String
    ) -> Paciente? {
        let partes = linha.split(
            separator: ";",
            maxSplits: 1,
            omittingEmptySubsequences: false
        )
        guard partes.count == 2,
              partes[0].isEmpty == false else {
            return nil
        }
        let nome = String(partes[0])
        let campo = String(partes[1])
        let telefone = campo == "-" ? nil : campo
        return Paciente(nome: nome, telefone: telefone)
    }

    public static func interpretar(
        _ texto: String
    ) -> Leitura {
        var fila = Fila()
        var rejeitadas: [String] = []

        for parte in texto.split(separator: "\n") {
            let linha = String(parte)
            if let p = paciente(de: linha) {
                fila.chegar(p)
            } else {
                rejeitadas.append(linha)
            }
        }
        return Leitura(fila: fila, rejeitadas: rejeitadas)
    }

    public static func carregar(
        _ caminho: String
    ) throws(ErroDeArquivo) -> Leitura {
        guard let dados = FileManager.default
            .contents(atPath: caminho),
              let texto = String(
                data: dados, encoding: .utf8
              ) else {
            throw .naoAbriu(caminho: caminho)
        }
        return interpretar(texto)
    }
}
