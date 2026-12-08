var pendentes: [() -> Void] = []

func agendar(_ tarefa: () -> Void) {
    pendentes.append(tarefa)
}
