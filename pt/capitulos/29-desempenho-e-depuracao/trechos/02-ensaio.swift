func chamar(posicao: Int, total: Int) -> Int {
    precondition(posicao > 0, "posição começa em 1")
    assert(posicao <= total, "posição além da fila")
    return posicao - 1
}

print(chamar(posicao: 1, total: 3))
