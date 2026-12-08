import Testing
@testable import SerraCore

@Suite struct ConferenciaTests {
    let fila = Fila(pacientes: [
        Paciente(nome: "Amélia", telefone: "0243"),
        Paciente(nome: "Inês", telefone: nil),
    ])

    @Test func iguais() {
        #expect(
            fila.comparar(papel: ["Amélia", "Inês"]).isEmpty
        )
    }

    @Test func acentoImporta() {
        #expect(
            fila.comparar(papel: ["Amélia", "Ines"]) == [
                .nomeDiferente(
                    posicao: 2, tela: "Inês", papel: "Ines"
                ),
            ]
        )
    }

    @Test func ordemImporta() {
        #expect(
            fila.comparar(papel: ["Inês", "Amélia"])
                .count == 2
        )
    }
}
