import Foundation

func avisar(_ texto: String) {
    FileHandle.standardError.write(
        Data((texto + "\n").utf8)
    )
}

print("resultado")
avisar("aviso")
