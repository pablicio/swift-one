struct Paciente {
    var nome: String
}

let original = Paciente(nome: "Davi")
var copia = original

copia.nome = "Inês"

print(original.nome)
print(copia.nome)
