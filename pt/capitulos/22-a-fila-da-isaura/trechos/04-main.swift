import SerraCore

let fila = Fila(pacientes: [
    Paciente(nome: "Amélia", telefone: "0243"),
    Paciente(nome: "Ines", telefone: nil),
    Paciente(nome: "Davi", telefone: nil),
])

let papel = ["Amélia", "Inês", "Davi", "Benedito"]

for d in fila.comparar(papel: papel) {
    print(d)
}
