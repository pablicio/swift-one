func trocar<T>(_ par: (T, T)) -> (T, T) {
    (par.1, par.0)
}

print(trocar((1, 2)))
print(trocar(("Davi", "Inês")))
