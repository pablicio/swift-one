import Foundation
import SerraCore

let uso = """
Uso:
  serra lista ARQUIVO
  serra conferir ARQUIVO PAPEL
"""

func avisar(_ texto: String) {
    FileHandle.standardError.write(
        Data((texto + "\n").utf8)
    )
}

func nomes(em caminho: String) throws -> [String] {
    let texto = try String(
        contentsOfFile: caminho,
        encoding: .utf8
    )
    return texto.split(separator: "\n").map(String.init)
}

func executar(_ args: [String]) -> Int32 {
    do {
        switch args.first {
        case "lista" where args.count == 2:
            let l = try Leitor.carregar(args[1])
            print(l.fila.textoDaChamada())
            for linha in l.rejeitadas {
                avisar("linha rejeitada: \(linha)")
            }
            return 0

        case "conferir" where args.count == 3:
            let l = try Leitor.carregar(args[1])
            let papel = try nomes(em: args[2])
            print(l.fila.relatorio(papel: papel))
            let ok = l.fila.comparar(papel: papel).isEmpty
            return ok ? 0 : 1

        default:
            avisar(uso)
            return 64
        }
    } catch {
        avisar("erro: \(error)")
        return 2
    }
}

exit(executar(Array(CommandLine.arguments.dropFirst())))
