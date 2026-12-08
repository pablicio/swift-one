func consultar(_ nome: String, ms: Int) async -> String {
    try? await Task.sleep(for: .milliseconds(ms))
    return nome
}

let relogio = ContinuousClock()

let tempo = await relogio.measure {
    async let a = consultar("recepção", ms: 200)
    async let b = consultar("salas", ms: 200)
    async let c = consultar("papel", ms: 200)

    print(await [a, b, c])
}

print(tempo < .milliseconds(500))
