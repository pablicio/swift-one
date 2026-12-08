import Foundation

let instante = Date(timeIntervalSince1970: 0)
let formato = ISO8601DateFormatter()

print(formato.string(from: instante))
print(formato.date(from: "2026-11-04T10:30:00Z") != nil)
