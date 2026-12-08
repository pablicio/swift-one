actor Sala {
    var livre = true

    func ocupar(_ nome: String) async -> Bool {
        guard livre else { return false }
        livre = false
        try? await Task.sleep(for: .milliseconds(10))
        return true
    }
}

let sala = Sala()

async let a = sala.ocupar("Davi")
async let b = sala.ocupar("Inês")

print(await [a, b].filter { $0 }.count)
