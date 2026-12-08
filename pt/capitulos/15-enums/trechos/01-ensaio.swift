enum EstadoFila {
    case aguardando
    case chamado
    case atendido
    case ausente
}

var estado = EstadoFila.aguardando
print(estado)

estado = .chamado
print(estado)
print(estado == .chamado)
