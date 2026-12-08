struct P {
    let nome: String
    let telefone: String?
}

let manha = [
    P(nome: "Amélia", telefone: "0243"),
    P(nome: "Davi", telefone: nil),
]

let sem = manha.first { $0.telefone == nil }
print(sem?.nome ?? "todos têm")
print(manha.contains { $0.nome == "Davi" })
print(manha.allSatisfy { $0.nome.isEmpty == false })
print(manha.firstIndex { $0.nome == "Davi" } ?? -1)
