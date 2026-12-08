struct Paciente {
    let nome: String
    var telefone: String?

    var temTelefone: Bool {
        telefone != nil
    }

    var iniciais: String {
        get {
            String(nome.prefix(2)).uppercased()
        }
    }
}

let p = Paciente(nome: "Inês", telefone: nil)

print(p.temTelefone, p.iniciais)
