func endereco(_ a: [Int]) -> UnsafeRawPointer? {
    a.withUnsafeBytes { $0.baseAddress }
}

var a = Array(repeating: 0, count: 1_000)
var b = a

print(endereco(a) == endereco(b))

b[0] = 1

print(endereco(a) == endereco(b))
print(a[0], b[0])
