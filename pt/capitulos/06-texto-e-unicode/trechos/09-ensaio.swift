import Foundation

let linha = "  inês ; 0243 "
let partes = linha.split(separator: ";")

let nome = partes[0]
    .trimmingCharacters(in: .whitespaces)
    .capitalized
let telefone = partes[1]
    .trimmingCharacters(in: .whitespaces)

print("\(nome) | \(telefone)")
