import SwiftCrossUI

struct BotaoPrincipal: View {
    let titulo: String
    var ativo = true
    var contorno = false
    let acao: @MainActor @Sendable () -> Void

    var body: some View {
        Button(action: acao) {
            Text(titulo)
                .fontWeight(.semibold)
                .foregroundColor(corDoTitulo)
                .frame(maxWidth: .infinity)
                .padding(14)
                .background(fundo)
                .cornerRadius(14)
                .overlay {
                    RoundedRectangle(cornerRadius: 14)
                        .stroke(contorno ? Estilo.azul : fundo)
                }
        }
        .buttonStyle(.plain)
        .disabled(!ativo)
    }

    var corDoTitulo: Color {
        contorno ? Estilo.azul : .white
    }

    var fundo: Color {
        if contorno { return Estilo.azulClaro }
        return ativo ? Estilo.azul : Estilo.cinza
    }
}
