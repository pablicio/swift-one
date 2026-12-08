let horario = (7, 30)

switch horario {
case (7, 30):
    print("hora exata")
case (7, let m) where m < 30:
    print("faltam \(30 - m) minutos")
case (let h, _) where h < 7:
    print("muito cedo")
default:
    print("já passou")
}

let antes = (7, 12)

switch antes {
case (7, let m) where m < 30:
    print("faltam \(30 - m) minutos")
default:
    print("outro")
}
