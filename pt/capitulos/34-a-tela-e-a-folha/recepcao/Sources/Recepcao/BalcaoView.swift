import Foundation
import SwiftCrossUI
import SerraCore

struct BalcaoView: View {
    @State var nome = ""
    @State var telefone = ""
    @State var semTelefone = false
    let registrar: @MainActor @Sendable (Paciente) -> Void
    let cancelar: @MainActor @Sendable () -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            Text("Nova chegada")
                .font(.title2)
                .fontWeight(.bold)
                .foregroundColor(Estilo.texto)
            Text("Nome")
                .font(.footnote)
                .foregroundColor(Estilo.cinza)
            TextField("Nome do paciente", text: $nome)
            Text("Telefone")
                .font(.footnote)
                .foregroundColor(Estilo.cinza)
            TextField("Só números", text: $telefone)
                .disabled(semTelefone)
            Toggle("Sem telefone", isOn: $semTelefone)
                .toggleStyle(.switch)
            BotaoPrincipal(
                titulo: "Registrar chegada",
                ativo: podeRegistrar
            ) {
                registrar(paciente)
            }
            BotaoPrincipal(
                titulo: "Cancelar",
                contorno: true,
                acao: cancelar
            )
        }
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

    var nomeLimpo: String {
        nome.trimmingCharacters(in: .whitespaces)
    }

    var podeRegistrar: Bool {
        !nomeLimpo.isEmpty
    }

    var paciente: Paciente {
        Paciente(
            nome: nomeLimpo,
            telefone: semTelefone ? nil : telefone
        )
    }
}
