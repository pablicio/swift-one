var pendentes: [() -> Void] = []

func agendar(_ tarefa: @escaping () -> Void) {
    pendentes.append(tarefa)
}

agendar { print("abrir fila") }
agendar { print("chamar primeiro") }

print("agendado:", pendentes.count)

for tarefa in pendentes {
    tarefa()
}
