extension String {
    var soDigitos: String {
        filter(\.isNumber)
    }
}

extension Int {
    var emReais: String {
        let c = self % 100
        return "R$ \(self / 100),\(c < 10 ? "0" : "")\(c)"
    }
}

print("(24) 0243".soDigitos)
print(340_000.emReais)
