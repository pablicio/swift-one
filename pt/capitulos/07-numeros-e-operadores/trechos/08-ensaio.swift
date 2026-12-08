import Foundation

let x = 2.5

print(x.rounded())
print(x.rounded(.down))
print(x.rounded(.up))
print(x.rounded(.toNearestOrEven))
print(Int(x.rounded()))
print(String(format: "%.2f", 3.14159))
