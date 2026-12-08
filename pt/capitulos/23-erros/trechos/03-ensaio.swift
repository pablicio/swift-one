enum E: Error { case falhou }

func baixo() throws -> Int { throw E.falhou }

func medio() throws -> Int {
    let n = try baixo()
    return n + 1
}

do {
    print(try medio())
} catch {
    print("capturado no topo:", error)
}
