import Testing
@testable import SerraCore

@Test func comTelefone() {
    let p = Paciente(nome: "Amélia", telefone: "0243")

    #expect(p.contato == "0243")
}

@Test("Paciente sem telefone continua na fila")
func semTelefone() {
    var fila = Fila()
    fila.chegar(Paciente(nome: "Davi", telefone: nil))

    #expect(fila.nomes == ["Davi"])
    #expect(fila.pacientes[0].contato == "sem telefone")
}
