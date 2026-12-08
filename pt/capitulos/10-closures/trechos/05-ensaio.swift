var preco = 3400
let ver = { preco }

preco = 5000
print(ver())

var fixo = 3400
let copia = { [fixo] in fixo }

fixo = 5000
print(copia())
