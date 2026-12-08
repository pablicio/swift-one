let telefone: String? = "0243"
let ramal: String? = nil

if let telefone {
    print(telefone.count)
}

if let telefone, telefone.hasPrefix("0") {
    print("começa com zero")
}

if let telefone, let ramal {
    print(telefone, ramal)
} else {
    print("falta um dos dois")
}
