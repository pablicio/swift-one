import SerraCore

var fila = Fila()

fila.chegar(Paciente(nome: "Amélia", telefone: "0243"))
fila.chegar(Paciente(nome: "Davi", telefone: nil))

for p in fila.pacientes {
    print(p.nome, "-", p.contato)
}
