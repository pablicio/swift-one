enum EstadoFila {
    case aguardando, chamado, atendido, ausente, remarcado
}

func texto(_ e: EstadoFila) -> String {
    switch e {
    case .aguardando: "na fila"
    case .chamado: "pode vir"
    case .atendido: "atendido"
    case .ausente: "não respondeu"
    }
}
