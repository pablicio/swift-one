for ordem in 1...3 {
    print(ordem)
}

let nomes = ["Amélia", "Davi", "Inês"]

for nome in nomes {
    print(nome)
}

for (i, nome) in nomes.enumerated() {
    print(i + 1, nome)
}

for _ in 1...2 {
    print("toque")
}
