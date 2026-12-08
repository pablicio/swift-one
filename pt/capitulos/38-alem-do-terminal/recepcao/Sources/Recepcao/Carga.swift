import SerraCore

enum Carga {
    case pronta(Leitura)
    case falhou(String)

    static func ler(_ caminho: String) -> Carga {
        do {
            return .pronta(try Leitor.carregar(caminho))
        } catch {
            return .falhou(error.description)
        }
    }
}
