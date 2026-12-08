import SwiftCrossUI
import DefaultBackend

#if canImport(AppKitBackend)
import AppKitBackend
#elseif canImport(GtkBackend)
import GtkBackend
#elseif canImport(WinUIBackend)
import WinUIBackend
#endif

@main
struct RecepcaoApp: App {
    var body: some Scene {
        WindowGroup("Recepção") {
            VStack(alignment: .leading, spacing: 8) {
                Text("Fila da manhã")
                    .font(.title)
                Text("Ambulatório Serra Nova")
                    .foregroundColor(.gray)
            }
            .padding()
        }
        .defaultSize(width: 400, height: 860)
    }
}
