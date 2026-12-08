enum Contato {
    case telefone(String)
    case recado(para: String)
    case semContato
}

func comoFalar(_ c: Contato) -> String {
    switch c {
    case .telefone(let numero):
        "ligar para \(numero)"
    case .recado(para: let pessoa):
        "deixar recado com \(pessoa)"
    case .semContato:
        "aguardar na recepção"
    }
}

print(comoFalar(.telefone("0243")))
print(comoFalar(.recado(para: "Seu Damião")))
print(comoFalar(.semContato))
