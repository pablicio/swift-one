enum Estado { case aguardando, chamado, atendido }

struct Paciente {
    let nome: String
    let telefone: String?
    let estado: Estado
}

let manha = [
    Paciente(nome: "Amélia", telefone: "0243",
             estado: .atendido),
    Paciente(nome: "Davi", telefone: nil,
             estado: .chamado),
    Paciente(nome: "Inês", telefone: "",
             estado: .aguardando),
    Paciente(nome: "Benedito", telefone: nil,
             estado: .aguardando),
]

let nomes = manha.map { $0.nome }
let esperando = manha.filter { $0.estado == .aguardando }
let semTelefone = manha.filter { $0.telefone == nil }

print(nomes)
print(esperando.count)
print(semTelefone.map(\.nome))
