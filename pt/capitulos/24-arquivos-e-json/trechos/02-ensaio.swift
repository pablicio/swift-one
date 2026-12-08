import Foundation

struct Registro: Codable {
    let nome: String
    let sala: Int

    enum CodingKeys: String, CodingKey {
        case nome = "patient_name"
        case sala = "room"
    }
}

let texto = #"{"patient_name":"Davi","room":2}"#
let r = try JSONDecoder().decode(
    Registro.self,
    from: Data(texto.utf8)
)

print(r.nome, r.sala)
