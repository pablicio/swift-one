var verba = 10_000
var chamadas = 0

while verba >= 3400 {
    verba -= 3400
    chamadas += 1
}

print(chamadas, verba)

var tentativas = 0

repeat {
    tentativas += 1
} while tentativas < 3

print(tentativas)
