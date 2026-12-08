import SwiftUI
import SerraCore

enum Aba {
    case fila, conferencia

    var rotulo: String {
        switch self {
        case .fila: "Fila"
        case .conferencia: "Conferência"
        }
    }

    var titulo: String {
        switch self {
        case .fila: "Fila da recepção"
        case .conferencia: "Conferência"
        }
    }
}

struct RecepcaoView: View {
    @State var fila: Fila
    @State var aba = Aba.fila
    @Binding var escuro: Bool
    let recusadas: Int

    init(leitura: Leitura, escuro: Binding<Bool>) {
        _fila = State(wrappedValue: leitura.fila)
        _escuro = escuro
        recusadas = leitura.rejeitadas.count
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            HStack {
                Text(aba.titulo)
                    .font(.largeTitle)
                    .fontWeight(.bold)
                    .foregroundColor(Estilo.texto)
                Spacer()
                Toggle("Escuro", isOn: $escuro)
                    .toggleStyle(.switch)
            }
            ScrollView {
                switch aba {
                case .fila:
                    ChamadaView(
                        fila: $fila, recusadas: recusadas
                    )
                case .conferencia:
                    ConferenciaView(fila: fila)
                }
            }
            BarraDeAbas(aba: $aba)
        }
        .frame(maxHeight: .infinity)
    }
}

struct BarraDeAbas: View {
    @Binding var aba: Aba

    var body: some View {
        HStack(spacing: 6) {
            botao(.fila)
            botao(.conferencia)
        }
        .padding(6)
        .background(
            ZStack {
                RoundedRectangle(cornerRadius: 16)
                    .fill(Estilo.cartao)
                RoundedRectangle(cornerRadius: 16)
                    .stroke(Estilo.borda)
            }
        )
    }

    func botao(_ alvo: Aba) -> some View {
        Button(action: { aba = alvo }) {
            Text(alvo.rotulo)
                .fontWeight(aba == alvo ? .semibold : .regular)
                .foregroundColor(corDoTexto(alvo))
                .frame(maxWidth: .infinity)
                .padding(10)
                .background(fundo(alvo))
                .cornerRadius(12)
        }
        .buttonStyle(.plain)
    }

    func corDoTexto(_ alvo: Aba) -> Color {
        aba == alvo ? Estilo.azul : Estilo.cinza
    }

    func fundo(_ alvo: Aba) -> Color {
        aba == alvo ? Estilo.azulClaro : Estilo.cartao
    }
}

#Preview {
    RecepcaoView(
        leitura: Leitor.interpretar("Amélia;0243\nDavi;-"),
        escuro: .constant(false)
    )
    .padding(20)
    .background(Estilo.fundo)
}
