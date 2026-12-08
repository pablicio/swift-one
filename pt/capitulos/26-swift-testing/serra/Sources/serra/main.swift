import SerraCore

do {
    let leitura = try Leitor.carregar("manha.txt")
    try leitura.fila.salvar(em: "fila.json")

    let volta = try Fila.abrir(de: "fila.json")

    print(volta == leitura.fila)
    print(volta.pacientes[1].telefone == nil)
    print(volta.pacientes[2].telefone == "")
} catch {
    print("falhou:", error)
}
