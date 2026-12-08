import Foundation
import SwiftCrossUI
import SerraCore

extension Estilo {
    static let verde = cor(0.13, 0.59, 0.33)
}

enum Folha {
    static func ler(_ caminho: String) -> [String]? {
        guard let texto = try? String(
            contentsOfFile: caminho, encoding: .utf8
        ) else {
            return nil
        }
        return texto.split(separator: "\n").map(String.init)
    }
}

struct Achado: Identifiable {
    let id: Int
    let texto: String
}

struct ConferenciaView: View {
    let fila: Fila
    let folha = Folha.ler("../serra/papel.txt")

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("A folha contra a tela, posição por posição.")
                .font(.footnote)
                .foregroundColor(Estilo.cinza)
            if let folha {
                resultado(achados(folha))
            } else {
                Text("Não consegui abrir ../serra/papel.txt.")
                    .foregroundColor(Estilo.alerta)
            }
        }
    }

    func achados(_ folha: [String]) -> [Achado] {
        fila.comparar(papel: folha).enumerated().map { i, d in
            Achado(id: i, texto: d.description)
        }
    }

    @ViewBuilder
    func resultado(_ lista: [Achado]) -> some View {
        if lista.isEmpty {
            Aviso(
                simbolo: "✓",
                texto: "Folha e tela conferem.",
                cor: Estilo.verde
            )
        } else {
            ForEach(lista) { achado in
                Aviso(
                    simbolo: "!",
                    texto: achado.texto,
                    cor: Estilo.alerta
                )
            }
        }
    }
}

struct Aviso: View {
    let simbolo: String
    let texto: String
    let cor: Color

    var body: some View {
        HStack(spacing: 14) {
            ZStack {
                Circle()
                    .fill(cor)
                Text(simbolo)
                    .fontWeight(.bold)
                    .foregroundColor(.white)
            }
            .frame(width: 36, height: 36)
            Text(texto)
                .foregroundColor(Estilo.texto)
            Spacer()
        }
        .padding(14)
        .background(Estilo.cartao)
        .cornerRadius(14)
        .overlay {
            RoundedRectangle(cornerRadius: 14)
                .stroke(Estilo.borda)
        }
    }
}
