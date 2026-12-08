import SwiftCrossUI
import SerraCore

struct Linha: Identifiable {
    let id: Int
    let paciente: Paciente
}

extension Fila {
    var linhas: [Linha] {
        pacientes.enumerated().map { indice, paciente in
            Linha(id: indice + 1, paciente: paciente)
        }
    }
}

struct LinhaView: View {
    let linha: Linha

    var body: some View {
        HStack(spacing: 14) {
            NumeroRedondo(numero: linha.id, destaque: chamado)
            VStack(alignment: .leading, spacing: 2) {
                Text(linha.paciente.nome)
                    .fontWeight(.medium)
                    .foregroundColor(corDoNome)
                Text(linha.paciente.contato)
                    .font(.footnote)
                    .foregroundColor(corDoContato)
            }
            Spacer()
            Selo(estado: estado)
        }
        .padding(14)
        .background(chamado ? Estilo.azulClaro : Estilo.cartao)
        .cornerRadius(14)
        .overlay {
            RoundedRectangle(cornerRadius: 14)
                .stroke(Estilo.borda)
        }
    }

    var estado: EstadoFila {
        linha.paciente.estado
    }

    var chamado: Bool {
        estado == .chamado
    }

    var corDoNome: Color {
        switch estado {
        case .chamado: Estilo.azul
        case .atendido: Estilo.cinza
        default: Estilo.texto
        }
    }

    var corDoContato: Color {
        guard linha.paciente.telefone == nil else {
            return Estilo.cinza
        }
        return Estilo.alerta
    }
}
