import Foundation

struct Registro: Codable {
    let nome: String
}

do {
    _ = try JSONDecoder().decode(
        Registro.self,
        from: Data(#"{"idade":3}"#.utf8)
    )
} catch DecodingError.keyNotFound(let chave, _) {
    print("faltou:", chave.stringValue)
} catch {
    print(error)
}
