let nomes = ["Amélia", "", "Davi", "FIM", "Inês"]

for nome in nomes {
    if nome.isEmpty {
        continue
    }
    if nome == "FIM" {
        break
    }
    print(nome)
}

busca: for sala in 1...3 {
    for fila in 1...3 {
        if sala * fila == 4 {
            print(sala, fila)
            break busca
        }
    }
}
