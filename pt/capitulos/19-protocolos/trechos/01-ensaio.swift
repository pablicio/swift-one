protocol Saida {
    mutating func escrever(_ linha: String)
}

struct Tela: Saida {
    mutating func escrever(_ linha: String) {
        print("tela:", linha)
    }
}

struct Memoria: Saida {
    var linhas: [String] = []

    mutating func escrever(_ linha: String) {
        linhas.append(linha)
    }
}

func enviar(
    _ nomes: [String],
    para saida: inout some Saida
) {
    for nome in nomes {
        saida.escrever(nome)
    }
}

var tela = Tela()
var memoria = Memoria()

enviar(["Amélia"], para: &tela)
enviar(["Davi", "Inês"], para: &memoria)

print(memoria.linhas)
