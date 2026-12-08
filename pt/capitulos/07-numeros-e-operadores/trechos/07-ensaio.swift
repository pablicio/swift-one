print(Int8.max &+ 1)

let (valor, estourou) =
    Int8.max.addingReportingOverflow(1)

print(valor, estourou)
