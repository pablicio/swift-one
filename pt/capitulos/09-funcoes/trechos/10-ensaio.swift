func linha(ordem: Int, nome: String) -> String {
    func ordemTexto() -> String {
        ordem < 10 ? "0\(ordem)" : "\(ordem)"
    }
    return "\(ordemTexto()) \(nome)"
}

print(linha(ordem: 3, nome: "Davi"))
print(linha(ordem: 12, nome: "Inês"))
