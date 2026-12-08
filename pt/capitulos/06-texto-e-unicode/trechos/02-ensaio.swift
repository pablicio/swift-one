let junto = "ê"
let separado = "e\u{0302}"

print(junto, separado)
print(junto == separado)
print(junto.count, separado.count)
print(junto.unicodeScalars.count)
print(separado.unicodeScalars.count)
