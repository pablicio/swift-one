let telefones: [String?] = ["0243", nil, "0198"]

print(telefones.compactMap { $0 })
print(telefones.count)
