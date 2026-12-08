func abrirTurno() {
    print("abriu")
    defer { print("fechou") }

    print("trabalhando")
}

abrirTurno()
