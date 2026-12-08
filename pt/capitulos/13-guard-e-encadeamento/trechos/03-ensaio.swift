let idades = ["34", "x", "61"]

for texto in idades {
    guard let idade = Int(texto) else {
        print("ignorei \(texto)")
        continue
    }
    print(idade + 1)
}
