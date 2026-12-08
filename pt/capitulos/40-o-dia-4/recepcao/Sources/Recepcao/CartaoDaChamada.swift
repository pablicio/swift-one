import SwiftCrossUI

struct CartaoDaChamada: View {
    let linha: Linha
    let concluir: @MainActor @Sendable () -> Void

    var body: some View {
        VStack(spacing: 12) {
            Text("Em atendimento")
                .font(.headline)
                .foregroundColor(Estilo.azul)
            ZStack {
                Circle()
                    .fill(Estilo.azul)
                Text("\(linha.id)")
                    .font(.system(size: 34, weight: .bold))
                    .foregroundColor(.white)
            }
            .frame(width: 72, height: 72)
            Text("\(linha.paciente.nome), pode vir.")
                .font(.title2)
                .fontWeight(.bold)
                .foregroundColor(Estilo.texto)
            BotaoPrincipal(
                titulo: "✓ Concluir atendimento",
                contorno: true,
                acao: concluir
            )
        }
        .frame(maxWidth: .infinity)
        .padding(18)
        .background(
            ZStack {
                RoundedRectangle(cornerRadius: 18)
                    .fill(Estilo.cartao)
                RoundedRectangle(cornerRadius: 18)
                    .stroke(Estilo.borda)
            }
        )
    }
}
