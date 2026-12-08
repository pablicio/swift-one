func consultar(_ nome: String, ms: Int) async -> String {
    try? await Task.sleep(for: .milliseconds(ms))
    return "\(nome): ok"
}

print(await consultar("recepção", ms: 20))
print(await consultar("salas", ms: 10))
