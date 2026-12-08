import Foundation

print("Inês" == "Ines")
print("Inês".lowercased() == "inês")
print("a" < "b")
print("Zeca" < "amélia")

let igualSemAcento = "Inês".compare(
    "ines",
    options: [.caseInsensitive, .diacriticInsensitive]
)
print(igualSemAcento == .orderedSame)
