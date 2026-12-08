enum E: Error { case falhou }

func ler(_ ok: Bool) throws -> String {
    if ok { return "dados" }
    throw E.falhou
}

print(try? ler(true) as Any)
print((try? ler(false)) ?? "padrão")
print(try! ler(true))
