func iguais<A: Sequence, B: Sequence>(
    _ a: A,
    _ b: B
) -> Bool where A.Element == B.Element,
    A.Element: Equatable {
    Array(a) == Array(b)
}

print(iguais([1, 2], 1...2))
print(iguais(["a"], ["b"]))
