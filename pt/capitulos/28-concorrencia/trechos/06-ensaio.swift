actor Placar {
    private(set) var chamados = 0

    func registrar() {
        chamados += 1
    }
}

let placar = Placar()

await withTaskGroup(of: Void.self) { grupo in
    for _ in 1...1_000 {
        grupo.addTask {
            await placar.registrar()
        }
    }
}

print(await placar.chamados)
