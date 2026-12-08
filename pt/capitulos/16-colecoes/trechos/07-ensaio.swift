let salas = ["Inês": 3, "Amélia": 1, "Davi": 2]

for nome in salas.keys.sorted() {
    print(nome, salas[nome] ?? 0)
}
