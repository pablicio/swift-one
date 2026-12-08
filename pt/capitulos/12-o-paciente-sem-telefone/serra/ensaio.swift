let telefone: String? = "0243"

switch telefone {
case .none:
    print("ausente")
case .some(""):
    print("em branco")
case .some(let numero):
    print(numero)
}
