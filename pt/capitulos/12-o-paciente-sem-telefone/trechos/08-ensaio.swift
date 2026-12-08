let valor: String? = nil

guard let texto = valor else {
    fatalError("configuração sem valor obrigatório")
}

print(texto)
