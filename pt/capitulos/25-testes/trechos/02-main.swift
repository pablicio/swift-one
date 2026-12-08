import Foundation
import SerraCore

var falhas = 0

func confere(
    _ nome: String,
    _ obtido: String,
    _ esperado: String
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

exit(falhas == 0 ? 0 : 1)
