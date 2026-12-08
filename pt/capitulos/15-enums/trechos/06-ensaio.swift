enum EstadoFila: String, CaseIterable {
    case aguardando
    case chamado
    case atendido = "ok"
}

print(EstadoFila.chamado.rawValue)
print(EstadoFila.atendido.rawValue)
print(EstadoFila(rawValue: "ok") as Any)
print(EstadoFila(rawValue: "aguardndo") as Any)
print(EstadoFila.allCases.count)
