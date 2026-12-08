enum EstadoFila {
    case aguardando, chamado, atendido, ausente

    var encerrado: Bool {
        self == .atendido || self == .ausente
    }

    func seguinte(respondeu: Bool) -> EstadoFila {
        switch self {
        case .aguardando:
            .chamado
        case .chamado:
            respondeu ? .atendido : .ausente
        case .atendido, .ausente:
            self
        }
    }
}

var e = EstadoFila.aguardando
e = e.seguinte(respondeu: true)
print(e, e.encerrado)
e = e.seguinte(respondeu: false)
print(e, e.encerrado)
