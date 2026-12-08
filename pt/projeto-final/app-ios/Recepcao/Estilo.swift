import SwiftUI
import UIKit

enum Estilo {
    static let azul = cor(0.15, 0.39, 0.93)
    static let azulClaro = par(
        cor(0.91, 0.94, 1.00), cor(0.13, 0.20, 0.38)
    )
    static let fundo = par(
        cor(0.96, 0.97, 0.98), cor(0.06, 0.07, 0.09)
    )
    static let cartao = par(
        cor(1.00, 1.00, 1.00), cor(0.12, 0.13, 0.16)
    )
    static let borda = par(
        cor(0.89, 0.90, 0.93), cor(0.22, 0.24, 0.28)
    )
    static let texto = par(
        cor(0.07, 0.09, 0.15), cor(0.95, 0.96, 0.98)
    )
    static let cinza = par(
        cor(0.45, 0.48, 0.55), cor(0.62, 0.65, 0.71)
    )
    static let alerta = par(
        cor(0.85, 0.42, 0.08), cor(0.98, 0.60, 0.25)
    )

    static func cor(
        _ vermelho: Double, _ verde: Double, _ azul: Double
    ) -> Color {
        Color(red: vermelho, green: verde, blue: azul)
    }

    static func par(_ claro: Color, _ escuro: Color) -> Color {
        Color(UIColor { tracos in
            tracos.userInterfaceStyle == .dark
                ? UIColor(escuro) : UIColor(claro)
        })
    }
}
