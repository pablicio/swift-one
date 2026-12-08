struct Paciente {
    let nome: String
    let telefone: String?
}

let davi = Paciente(nome: "Davi", telefone: nil)
let ines = Paciente(nome: "Inês", telefone: "0198")

print(davi.nome)
print(ines.telefone ?? "sem telefone")
print(davi)
