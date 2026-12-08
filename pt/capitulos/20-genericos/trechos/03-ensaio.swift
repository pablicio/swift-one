func maior<T: Comparable>(_ a: T, _ b: T) -> T {
    a > b ? a : b
}

func contar<T: Equatable>(
    _ alvo: T,
    em lista: [T]
) -> Int {
    lista.filter { $0 == alvo }.count
}

print(maior(3, 9))
print(maior("Davi", "Inês"))
print(contar("Davi", em: ["Davi", "Inês", "Davi"]))
