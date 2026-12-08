func linha(
    nome: String?,
    sala: String?
) -> String? {
    guard let nome, let sala,
          let numero = Int(sala) else {
        return nil
    }
    return "\(nome), sala \(numero)"
}

print(linha(nome: "Davi", sala: "2") ?? "incompleto")
print(linha(nome: "Davi", sala: "x") ?? "incompleto")
print(linha(nome: nil, sala: "2") ?? "incompleto")
