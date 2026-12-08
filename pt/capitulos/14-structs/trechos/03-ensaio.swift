struct Paciente {
    let nome: String
    var telefone: String?
    var chamadas = 0

    func linha() -> String {
        "\(nome) (\(telefone ?? "sem telefone"))"
    }

    mutating func chamar() {
        chamadas += 1
    }
}

var p = Paciente(nome: "Davi", telefone: nil)

p.chamar()
p.chamar()

print(p.linha(), p.chamadas)
