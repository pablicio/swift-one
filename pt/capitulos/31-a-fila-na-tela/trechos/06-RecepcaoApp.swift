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

    var body: some Scene {
        WindowGroup("Recepção") {
            VStack(alignment: .leading, spacing: 12) {
                Text("Fila da manhã")
                    .font(.title)
                switch carga {
                case .pronta(let leitura):
                    FilaView(leitura: leitura)
                case .falhou(let motivo):
                    Text(motivo)
                        .foregroundColor(.red)
                }
            }
            .padding()
            .frame(
                maxWidth: .infinity,
                maxHeight: .infinity,
                alignment: .topLeading
            )
        }
        .defaultSize(width: 400, height: 860)
    }
}
