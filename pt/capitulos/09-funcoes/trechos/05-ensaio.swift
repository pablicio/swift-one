func chamada(
    _ nome: String,
    sala: Int = 1,
    urgente: Bool = false
) -> String {
    let inicio = urgente ? "Atenção: " : ""
    return "\(inicio)\(nome), sala \(sala)."
}

print(chamada("Davi"))
print(chamada("Inês", sala: 3))
print(chamada("Amélia", urgente: true))
