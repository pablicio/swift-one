let minutos = 7 * 60 + 29

if minutos >= 450 {
    print("chamada")
} else if minutos >= 420 {
    print("preparação")
} else {
    print("fechado")
}

let etapa = if minutos >= 450 { "chamada" } else { "antes" }
print(etapa)
