func dobro(_ n: Int) -> Int {
    n * 2
}

let operacao: (Int) -> Int = dobro

print(operacao(43))
print(type(of: operacao))
