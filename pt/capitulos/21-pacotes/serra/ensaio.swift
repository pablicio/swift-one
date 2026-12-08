enum Falha: Error {
    case semSala
}

func sala(_ texto: String) -> Result<Int, Falha> {
    if let n = Int(texto) {
        return .success(n)
    }
    return .failure(.semSala)
}

for entrada in ["2", "x"] {
    switch sala(entrada) {
    case .success(let n): print("sala", n)
    case .failure(let erro): print("falhou:", erro)
    }
}
