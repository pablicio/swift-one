let hora = 7

switch hora {
case 0..<6:
    print("fechado")
case 6, 7:
    print("preparação")
case 8...12:
    print("manhã")
default:
    print("tarde")
}
