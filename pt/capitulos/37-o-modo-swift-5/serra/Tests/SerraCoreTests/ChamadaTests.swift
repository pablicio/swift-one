import Testing
@testable import SerraCore

@Suite("Chamar o próximo")
struct ChamadaTests {
    @Test func chamaNaOrdemDeChegada() {
        var fila = Fila()
        fila.chegar(Paciente(nome: "Amélia", telefone: "0243"))
        fila.chegar(Paciente(nome: "Davi", telefone: nil))

        #expect(fila.chamarProximo()?.nome == "Amélia")
        #expect(fila.chamarProximo()?.nome == "Davi")
        #expect(fila.pacientes[0].estado == .atendido)
        #expect(fila.temQuemChamar == false)
    }

    @Test func concluiSemChamarOutro() {
        var fila = Fila()
        fila.chegar(Paciente(nome: "Davi", telefone: nil))
        fila.chamarProximo()
        fila.concluirAtendimento()

        #expect(fila.chamado == nil)
        #expect(fila.pacientes[0].estado == .atendido)
    }
}
