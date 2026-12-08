func registrar(_ total: inout Int) {
    total += 1
}

var chegadas = 0
registrar(&chegadas)
registrar(&chegadas)

print(chegadas)
