import SwiftUI
import SerraCore

@main
struct RecepcaoApp: App {
    let carga = Carga.ler(Recurso.caminho("manha"))
    @State var escuro = false

    var body: some Scene {
        WindowGroup {
            VStack(alignment: .leading, spacing: 16) {
                switch carga {
                case .pronta(let leitura):
                    RecepcaoView(
                        leitura: leitura, escuro: $escuro
                    )
                case .falhou(let motivo):
                    Text("Recepção")
                        .font(.largeTitle)
                        .fontWeight(.bold)
                    Text(motivo)
                        .foregroundColor(Estilo.alerta)
                }
            }
            .padding(20)
            .frame(
                maxWidth: .infinity,
                maxHeight: .infinity,
                alignment: .topLeading
            )
            .background(Estilo.fundo)
            .preferredColorScheme(escuro ? .dark : .light)
        }
    }
}
