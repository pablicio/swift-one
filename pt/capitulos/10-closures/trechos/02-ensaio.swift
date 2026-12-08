let numeros = [3, 1, 2]

let a = numeros.sorted(by: { (x: Int, y: Int) -> Bool in
    return x < y
})
let b = numeros.sorted(by: { x, y in x < y })
let c = numeros.sorted(by: { $0 < $1 })
let d = numeros.sorted { $0 < $1 }
let e = numeros.sorted(by: <)

print(a, b, c, d, e)
