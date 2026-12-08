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
            VStack(alignment: .leading, spacing: 16) {
                Text("Fila da recepção")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                    .foregroundColor(Estilo.texto)
                switch carga {
                case .pronta(let leitura):
                    ChamadaView(leitura: leitura)
                case .falhou(let motivo):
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
        }
        .defaultSize(width: 400, height: 860)
    }
}
