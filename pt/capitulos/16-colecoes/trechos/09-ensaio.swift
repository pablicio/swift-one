struct Paciente {
    let nome: String
    let telefone: String?
}

let chegada = [
    Paciente(nome: "Amélia", telefone: "0243"),
    Paciente(nome: "Davi", telefone: nil),
    Paciente(nome: "Inês", telefone: ""),
]

var ordem = 1

for p in chegada {
    print(ordem, p.nome)
    ordem += 1
}

print("pessoas:", chegada.count)
