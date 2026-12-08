import SwiftCrossUI
import SerraCore

extension EstadoFila {
    var rotulo: String {
        switch self {
        case .aguardando: "Aguardando"
        case .chamado: "Em atendimento"
        case .atendido: "Atendido"
        case .ausente: "Ausente"
        }
    }
}

struct NumeroRedondo: View {
    let numero: Int
    var destaque = false

    var body: some View {
        ZStack {
            Circle()
                .fill(cor)
            Text("\(numero)")
                .fontWeight(.semibold)
                .foregroundColor(corDoTexto)
        }
        .frame(width: 40, height: 40)
    }

    var cor: Color {
        destaque ? Estilo.azul : Estilo.azulClaro
    }

    var corDoTexto: Color {
        destaque ? .white : Estilo.texto
    }
}

struct Selo: View {
    let estado: EstadoFila

    var body: some View {
        Text(estado.rotulo)
            .font(.caption)
            .foregroundColor(cheio ? .white : cor)
            .padding(.horizontal, 12)
            .padding(.vertical, 5)
            .background(Capsule().fill(fundo))
            .overlay { Capsule().stroke(cor) }
    }

    var cheio: Bool { estado == .chamado }

    var fundo: Color {
        cheio ? cor : Estilo.cartao
    }

    var cor: Color {
        estado == .atendido ? Estilo.cinza : Estilo.azul
    }
}
