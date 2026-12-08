struct Paciente {
    let nome: String
    var telefone: String? = nil
    var sala = 1

    init(nomeBruto: String) {
        nome = nomeBruto.trimmingCharacters()
    }

    init(nome: String, telefone: String?) {
        self.nome = nome
        self.telefone = telefone
    }
}

extension String {
    func trimmingCharacters() -> String {
        var texto = Substring(self)
        while texto.first == " " { texto.removeFirst() }
        while texto.last == " " { texto.removeLast() }
        return String(texto)
    }
}

let a = Paciente(nomeBruto: "  Amélia ")
let b = Paciente(nome: "Davi", telefone: "0243")

print("[\(a.nome)]", a.sala, a.telefone == nil)
print(b.nome, b.telefone ?? "")
