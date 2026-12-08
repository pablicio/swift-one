enum ErroDeTurno: Error {
    case fechado
    case semSala(numero: Int)
}

func abrir(sala: Int) throws -> String {
    guard sala > 0 else {
        throw ErroDeTurno.fechado
    }
    guard sala <= 3 else {
        throw ErroDeTurno.semSala(numero: sala)
    }
    return "sala \(sala) aberta"
}

for sala in [1, 0, 9] {
    do {
        let texto = try abrir(sala: sala)
        print(texto)
    } catch ErroDeTurno.fechado {
        print("recepção fechada")
    } catch ErroDeTurno.semSala(let n) {
        print("não existe sala \(n)")
    } catch {
        print("outro erro:", error)
    }
}
