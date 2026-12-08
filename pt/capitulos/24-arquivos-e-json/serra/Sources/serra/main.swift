import SerraCore

for caminho in ["manha.txt", "nao-existe.txt"] {
    do {
        let leitura = try Leitor.carregar(caminho)

        for p in leitura.fila.pacientes {
            print(p.nome, "-", p.contato)
        }
        print("rejeitadas:", leitura.rejeitadas)
    } catch {
        print(error)
    }
}
