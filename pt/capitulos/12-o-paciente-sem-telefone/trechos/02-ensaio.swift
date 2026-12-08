struct Paciente {
    let nome: String
    let telefone: String?
}

let fila = [
    Paciente(nome: "Amélia", telefone: "0243"),
    Paciente(nome: "Davi", telefone: nil),
    Paciente(nome: "Inês", telefone: "0198"),
]

for paciente in fila {
    let numero = paciente.telefone!
    print(paciente.nome, numero)
}

print("fila até o fim")
