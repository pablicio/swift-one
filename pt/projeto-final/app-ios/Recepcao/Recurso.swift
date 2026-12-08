import Foundation

enum Recurso {
    static func caminho(_ nome: String) -> String {
        let caminho = Bundle.main.path(
            forResource: nome, ofType: "txt"
        )
        return caminho ?? nome
    }
}
