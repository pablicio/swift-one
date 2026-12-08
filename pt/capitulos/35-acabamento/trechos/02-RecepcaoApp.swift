import SwiftCrossUI
import DefaultBackend
import SerraCore

#if canImport(AppKitBackend)
import AppKitBackend
#elseif canImport(GtkBackend)
import GtkBackend
#elseif canImport(WinUIBackend)
import WinUIBackend
#endif

@main
struct RecepcaoApp: App {
    let carga = Carga.ler("../serra/manha.txt")
    @State var escuro = false

    var body: some Scene {
        WindowGroup("Recepção") {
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
            .colorScheme(escuro ? .dark : .light)
        }
        .defaultSize(width: 400, height: 860)
    }
}
