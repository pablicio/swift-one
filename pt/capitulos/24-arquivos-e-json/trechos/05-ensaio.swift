import Foundation

let gestor = FileManager.default
let pasta = "temp-serra"

try gestor.createDirectory(
    atPath: pasta,
    withIntermediateDirectories: true
)

let caminho = pasta + "/nota.txt"

try "primeira linha\n".write(
    toFile: caminho,
    atomically: true,
    encoding: .utf8
)

print(gestor.fileExists(atPath: caminho))
print(try String(contentsOfFile: caminho, encoding: .utf8))
print(try gestor.contentsOfDirectory(atPath: pasta))

try gestor.removeItem(atPath: pasta)
print(gestor.fileExists(atPath: pasta))
