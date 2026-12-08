func novoContador() -> () -> Int {
    var total = 0
    return {
        total += 1
        return total
    }
}

let a = novoContador()
let b = novoContador()

print(a(), a(), a())
print(b())
