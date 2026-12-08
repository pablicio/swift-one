import SwiftCrossUI
import SerraCore

struct FilaView: View {
    let fila: Fila
    let recusadas: Int

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            ForEach(fila.linhas) { linha in
                LinhaView(linha: linha)
            }
            if recusadas > 0 {
                Text("Linhas recusadas: \(recusadas)")
                    .font(.footnote)
                    .foregroundColor(Estilo.alerta)
            }
        }
    }
}
