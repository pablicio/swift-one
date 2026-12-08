let hora = 9

let turno = switch hora {
case 6..<12: "manhã"
case 12..<18: "tarde"
default: "fora do horário"
}

print(turno)
