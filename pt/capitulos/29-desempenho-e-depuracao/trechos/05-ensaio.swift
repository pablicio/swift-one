let relogio = ContinuousClock()

let tempo = relogio.measure {
    var soma = 0
    for n in 1...100_000 {
        soma &+= n
    }
    print(soma)
}

print(tempo < .seconds(30))
