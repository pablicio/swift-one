import Foundation

let turno = ProcessInfo.processInfo
    .environment["TURNO"] ?? "manhã"

print(turno)
