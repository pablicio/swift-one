import Testing
@testable import SerraCore

@Test func nomeErrado() {
    let p = Paciente(nome: "Inês", telefone: nil)

    #expect(p.nome == "Ines")
}
