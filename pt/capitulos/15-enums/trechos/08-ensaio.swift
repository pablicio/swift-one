enum Contato {
    case telefone(String)
    case semContato
}

let c = Contato.telefone("0243")

if case .telefone(let n) = c {
    print(n.count)
}
