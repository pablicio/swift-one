struct Contador {
    var total = 0
    mutating func somar() { total += 1 }
}

let c = Contador()
c.somar()
