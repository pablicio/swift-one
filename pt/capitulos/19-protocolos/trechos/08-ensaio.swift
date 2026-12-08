protocol Relogio {
    var minutos: Int { get }
}

struct Fixo: Relogio {
    let minutos: Int
}

func podeChamar(_ r: some Relogio) -> Bool {
    r.minutos >= 450
}

print(podeChamar(Fixo(minutos: 449)))
print(podeChamar(Fixo(minutos: 450)))
