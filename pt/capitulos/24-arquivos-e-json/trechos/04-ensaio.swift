import Foundation

struct Item: Decodable {
    let nome: String
    let sala: Int

    enum K: String, CodingKey { case nome, sala }

    init(from decoder: Decoder) throws {
        let c = try decoder.container(keyedBy: K.self)
        nome = try c.decode(String.self, forKey: .nome)
        sala = try c.decodeIfPresent(
            Int.self, forKey: .sala
        ) ?? 1
    }
}

let i = try JSONDecoder().decode(
    Item.self,
    from: Data(#"{"nome":"Inês"}"#.utf8)
)

print(i.nome, i.sala)
