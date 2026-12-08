import Foundation
import SerraCore

var falhas = 0

func confere<T: Equatable>(
    _ nome: String,
    _ obtido: T,
    _ esperado: T
) {
    if obtido == esperado {
        print("ok      \(nome)")
    } else {
        falhas += 1
        print("FALHOU  \(nome)")
        print("  esperado: \(esperado)")
        print("  obtido:   \(obtido)")
    }
}

let com = Paciente(nome: "Amélia", telefone: "0243")
let sem = Paciente(nome: "Davi", telefone: nil)
let branco = Paciente(nome: "Inês", telefone: "")

confere("com telefone", com.contato, "0243")
confere("sem telefone", sem.contato, "sem telefone")
confere("em branco", branco.contato, "em branco")

let texto = "Amélia;0243\nDavi;-\nInês;\nsem separador"
let leitura = Leitor.interpretar(texto)

confere(
    "ordem de chegada",
    leitura.fila.nomes,
    ["Amélia", "Davi", "Inês"]
)
confere(
    "linha ruim separada",
    leitura.rejeitadas,
    ["sem separador"]
)
confere(
    "papel igual à tela",
    leitura.fila.comparar(
        papel: ["Amélia", "Davi", "Inês"]
    ),
    []
)

exit(falhas == 0 ? 0 : 1)
