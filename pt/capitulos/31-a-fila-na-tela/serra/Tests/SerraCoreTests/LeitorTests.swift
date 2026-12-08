import Testing
@testable import SerraCore

@Suite("Leitor da manhã")
struct LeitorTests {
    @Test(
        "Telefone de cada linha",
        arguments: [
            ("Davi;-", nil),
            ("Inês;", ""),
            ("Amélia;0243", "0243"),
        ] as [(String, String?)]
    )
    func telefone(linha: String, esperado: String?) throws {
        let p = try #require(Leitor.paciente(de: linha))

        #expect(p.telefone == esperado)
    }

    @Test(arguments: ["sem separador", ";0243", ""])
    func linhaRuim(linha: String) {
        #expect(Leitor.paciente(de: linha) == nil)
    }

    @Test func arquivoAusente() {
        #expect(throws: ErroDeArquivo.self) {
            try Leitor.carregar("nao-existe.txt")
        }
    }
}
