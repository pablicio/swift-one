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
            Text("Fila da manhã")
                .padding()
        }
        .defaultSize(width: 400, height: 860)
    }
}
