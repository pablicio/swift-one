struct Painel {
    var chamado = "" {
        didSet {
            print("de [\(oldValue)] para [\(chamado)]")
        }
    }
}

var p = Painel()
p.chamado = "Davi"
