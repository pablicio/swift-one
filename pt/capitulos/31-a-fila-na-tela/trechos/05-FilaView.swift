import SwiftCrossUI
import SerraCore

struct FilaView: View {
    let leitura: Leitura

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            ForEach(leitura.fila.linhas) { linha in
                Text("\(linha.id). \(linha.paciente.nome)")
            }
        }
    }
}
