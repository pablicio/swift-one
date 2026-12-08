var passos = 0

let primeiro = (1...1_000_000)
    .lazy
    .map { n -> Int in
        passos += 1
        return n * 2
    }
    .first { $0 > 4 }

print(primeiro ?? 0, passos)
