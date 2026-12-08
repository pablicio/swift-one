final class Painel {
    var chamado: String

    init(chamado: String) {
        self.chamado = chamado
    }
}

let a = Painel(chamado: "Davi")
let b = a

b.chamado = "Inês"

print(a.chamado)
print(a === b)

let c = Painel(chamado: "Inês")
print(a === c)
