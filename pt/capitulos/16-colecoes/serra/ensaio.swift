indirect enum Regiao {
    case sala(Int)
    case grupo(Regiao, Regiao)
}

func total(_ r: Regiao) -> Int {
    switch r {
    case .sala(let n): n
    case .grupo(let a, let b): total(a) + total(b)
    }
}

print(total(.grupo(.sala(2), .grupo(.sala(3), .sala(1)))))
