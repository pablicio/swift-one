let chegada = ["Inês", "Amélia", "Davi"]
let alfabetica = chegada.sorted()

print(alfabetica)
print(chegada)

let porTamanho = chegada.sorted {
    ($0.count, $0) < ($1.count, $1)
}

print(porTamanho)
