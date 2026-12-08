func descrever(_ telefone: String?) -> String {
    if let numero = telefone {
        if numero.isEmpty {
            return "em branco"
        }
        return "ligar para \(numero)"
    }
    return "não informado"
}

print(descrever("0243"))
print(descrever(""))
print(descrever(nil))
