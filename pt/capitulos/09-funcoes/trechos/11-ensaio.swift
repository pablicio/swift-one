func somaAte(_ n: Int) -> Int {
    n == 0 ? 0 : n + somaAte(n - 1)
}

print(somaAte(4))
