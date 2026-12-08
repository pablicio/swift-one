enum ErroDeSala: Error { case lotada }

func entrar(_ n: Int) throws(ErroDeSala) -> Int {
    if n > 3 { throw .lotada }
    return n
}

func abrirTurno() throws(ErroDeSala) {
    print("abriu")
    defer { print("fechou") }
    _ = try entrar(9)
    print("não chega")
}

do {
    try abrirTurno()
} catch {
    print(error == .lotada)
}
