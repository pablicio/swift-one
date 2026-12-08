import Foundation

let bruto = "  amélia souza  "
let limpo = bruto.trimmingCharacters(in: .whitespaces)

print("[\(limpo)]")
print(limpo.capitalized)
print(limpo.hasPrefix("amé"))
print(limpo.contains("souza"))
print(limpo.replacingOccurrences(of: " ", with: "_"))
print(limpo.split(separator: " "))
print(["a", "b"].joined(separator: ", "))
