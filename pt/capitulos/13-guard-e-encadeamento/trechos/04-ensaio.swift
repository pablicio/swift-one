struct Contato {
    let telefone: String?
}

struct Paciente {
    let nome: String
    let contato: Contato?
}

let a = Paciente(
    nome: "Amélia",
    contato: Contato(telefone: "0243")
)
let b = Paciente(
    nome: "Davi",
    contato: Contato(telefone: nil)
)
let c = Paciente(nome: "Inês", contato: nil)

for p in [a, b, c] {
    let tamanho = p.contato?.telefone?.count
    print(p.nome, tamanho ?? 0)
}
