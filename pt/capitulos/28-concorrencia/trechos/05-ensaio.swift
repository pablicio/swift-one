enum Falha: Error { case semResposta }

func consulta(_ ok: Bool) async throws -> Int {
    if ok { return 1 }
    throw Falha.semResposta
}

do {
    async let a = consulta(true)
    async let b = consulta(false)

    print(try await a + b)
} catch {
    print("falhou:", error)
}
