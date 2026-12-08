import Foundation

struct Paciente: Codable, Equatable {
    let nome: String
    let telefone: String?
}

let lista = [
    Paciente(nome: "Davi", telefone: nil),
    Paciente(nome: "Inês", telefone: ""),
]

let codificador = JSONEncoder()
codificador.outputFormatting = [.prettyPrinted, .sortedKeys]

let dados = try codificador.encode(lista)
print(String(decoding: dados, as: UTF8.self))

let volta = try JSONDecoder().decode(
    [Paciente].self,
    from: dados
)

print(volta == lista)
