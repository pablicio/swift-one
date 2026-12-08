struct Paciente: Equatable {
    let nome: String
    let telefone: String?
}

let a = Paciente(nome: "Davi", telefone: nil)
let b = Paciente(nome: "Davi", telefone: nil)
let c = Paciente(nome: "Davi", telefone: "")

print(a == b)
print(a == c)
