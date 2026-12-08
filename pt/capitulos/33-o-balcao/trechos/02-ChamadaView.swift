import SwiftCrossUI
import SerraCore

struct ChamadaView: View {
    @State var fila: Fila
    @State var balcaoAberto = false
    let recusadas: Int

    init(leitura: Leitura) {
        _fila = State(wrappedValue: leitura.fila)
        recusadas = leitura.rejeitadas.count
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            if balcaoAberto {
                BalcaoView(
                    registrar: { paciente in
                        fila.chegar(paciente)
                        balcaoAberto = false
                    },
                    cancelar: { balcaoAberto = false }
                )
            } else {
                BotaoPrincipal(
                    titulo: tituloDoBotao,
                    ativo: fila.temQuemChamar
                ) {
                    fila.chamarProximo()
                }
                BotaoPrincipal(
                    titulo: "+ Nova chegada",
                    contorno: true
                ) {
                    balcaoAberto = true
                }
                if let linha = emAtendimento {
                    CartaoDaChamada(linha: linha) {
                        fila.concluirAtendimento()
                    }
                }
                FilaView(fila: fila, recusadas: recusadas)
            }
        }
    }

    var tituloDoBotao: String {
        if fila.temQuemChamar { return "Chamar próximo" }
        if fila.chamado != nil { return "Ninguém aguardando" }
        return "Fila encerrada"
    }

    var emAtendimento: Linha? {
        fila.linhas.first { $0.paciente.estado == .chamado }
    }
}
