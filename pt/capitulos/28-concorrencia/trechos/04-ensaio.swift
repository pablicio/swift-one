let tarefa = Task {
    var voltas = 0

    while Task.isCancelled == false {
        voltas += 1
        try? await Task.sleep(for: .milliseconds(5))
    }
    return "parou com cuidado"
}

try await Task.sleep(for: .milliseconds(30))
tarefa.cancel()

print(await tarefa.value)
