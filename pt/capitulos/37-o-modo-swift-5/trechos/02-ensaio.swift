actor Placar {
    static let compartilhado = Placar()
    var total = 0

    func somar() {
        total += 1
    }
}

await Placar.compartilhado.somar()
print(await Placar.compartilhado.total)
