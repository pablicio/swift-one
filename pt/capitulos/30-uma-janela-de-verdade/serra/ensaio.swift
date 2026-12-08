var numeros: [Int] = []
numeros.reserveCapacity(1_000)

for n in 0..<1_000 {
    numeros.append(n)
}

print(numeros.count, numeros.capacity >= 1_000)
