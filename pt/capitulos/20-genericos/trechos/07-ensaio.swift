protocol Repositorio {
    associatedtype Item

    mutating func guardar(_ item: Item)
    func todos() -> [Item]
}

struct EmMemoria<T>: Repositorio {
    private var dados: [T] = []

    mutating func guardar(_ item: T) {
        dados.append(item)
    }

    func todos() -> [T] { dados }
}

func registrar<R: Repositorio>(
    _ item: R.Item,
    em repo: inout R
) {
    repo.guardar(item)
}

var repo = EmMemoria<String>()
registrar("Davi", em: &repo)

print(repo.todos())
