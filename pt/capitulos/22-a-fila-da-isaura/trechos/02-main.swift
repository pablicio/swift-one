import SerraCore

let fila = Fila(pacientes: [
    Paciente(
        nome: "Amélia",
        telefone: "0243",
        estado: .atendido
    ),
    Paciente(nome: "Davi", telefone: nil, estado: .chamado),
    Paciente(nome: "Inês", telefone: ""),
])

print(fila.textoDaChamada())
print()
print("Sem telefone:", fila.semTelefone)
