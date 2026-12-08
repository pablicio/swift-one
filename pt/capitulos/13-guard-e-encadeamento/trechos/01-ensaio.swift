func ligar(para telefone: String?) -> String {
    guard let numero = telefone else {
        return "sem telefone"
    }
    guard numero.isEmpty == false else {
        return "telefone em branco"
    }
    return "discando \(numero)"
}

print(ligar(para: "0243"))
print(ligar(para: ""))
print(ligar(para: nil))
