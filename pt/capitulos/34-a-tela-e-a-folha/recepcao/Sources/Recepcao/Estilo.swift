import SwiftCrossUI

enum Estilo {
    static let azul = cor(0.15, 0.39, 0.93)
    static let azulClaro = cor(0.91, 0.94, 1.00)
    static let fundo = cor(0.96, 0.97, 0.98)
    static let cartao = cor(1.00, 1.00, 1.00)
    static let borda = cor(0.89, 0.90, 0.93)
    static let texto = cor(0.07, 0.09, 0.15)
    static let cinza = cor(0.45, 0.48, 0.55)
    static let alerta = cor(0.85, 0.42, 0.08)

    static func cor(
        _ vermelho: Double, _ verde: Double, _ azul: Double
    ) -> Color {
        Color(red: vermelho, green: verde, blue: azul)
    }
}
