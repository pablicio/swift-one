import SwiftCrossUI
import SerraCore

struct FilaView: View {
    let leitura: Leitura

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            ForEach(leitura.fila.linhas) { linha in
                LinhaView(linha: linha)
            }
            if !leitura.rejeitadas.isEmpty {
                Text("Linhas recusadas: \(recusadas)")
                    .font(.footnote)
                    .foregroundColor(Estilo.alerta)
            }
        }
    }

    var recusadas: Int {
        leitura.rejeitadas.count
    }
}
