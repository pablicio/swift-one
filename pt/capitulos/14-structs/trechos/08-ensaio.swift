struct Contrato {
    static let centavosPorManha = 340_000

    static func total(manhas: Int) -> Int {
        manhas * centavosPorManha
    }
}

print(Contrato.total(manhas: 2))
