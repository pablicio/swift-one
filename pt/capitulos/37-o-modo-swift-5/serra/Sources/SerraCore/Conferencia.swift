public enum Divergencia: Equatable, Sendable {
    case nomeDiferente(
        posicao: Int, tela: String, papel: String
    )
    case faltaNaTela(posicao: Int, papel: String)
    case faltaNoPapel(posicao: Int, tela: String)
}

extension Fila {
    public func comparar(
        papel: [String]
    ) -> [Divergencia] {
        let tela = nomes
        let maior = max(tela.count, papel.count)
        var saida: [Divergencia] = []

        for i in 0..<maior {
            let posicao = i + 1
            let t = i < tela.count ? tela[i] : nil
            let p = i < papel.count ? papel[i] : nil

            switch (t, p) {
            case let (t?, p?) where t != p:
                saida.append(.nomeDiferente(
                    posicao: posicao, tela: t, papel: p
                ))
            case let (nil, p?):
                saida.append(.faltaNaTela(
                    posicao: posicao, papel: p
                ))
            case let (t?, nil):
                saida.append(.faltaNoPapel(
                    posicao: posicao, tela: t
                ))
            default:
                break
            }
        }
        return saida
    }
}
