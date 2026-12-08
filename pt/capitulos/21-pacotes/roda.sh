#!/bin/sh
# Swift One, 21-pacotes
# Aplica os arquivos do capítulo, na ordem do livro, e roda os comandos.
RAIZ=$(cd "$(dirname "$0")" && pwd)
cd "$RAIZ/serra"
mkdir -p "$(dirname "Package.swift")" && cp "$RAIZ/trechos/01-Package.swift" "Package.swift"
mkdir -p "$(dirname "Sources/SerraCore/Paciente.swift")" && cp "$RAIZ/trechos/02-Paciente.swift" "Sources/SerraCore/Paciente.swift"
mkdir -p "$(dirname "Sources/SerraCore/Fila.swift")" && cp "$RAIZ/trechos/03-Fila.swift" "Sources/SerraCore/Fila.swift"
mkdir -p "$(dirname "Sources/serra/main.swift")" && cp "$RAIZ/trechos/04-main.swift" "Sources/serra/main.swift"
swift build
swift run serra
.build/debug/serra
mkdir -p "$(dirname "Sources/serra/main.swift")" && cp "$RAIZ/trechos/05-main.swift" "Sources/serra/main.swift"
# falha: o capítulo mostra este erro
swift build || echo "(erro esperado: o capítulo mostra esta falha)"
mkdir -p "$(dirname "Sources/serra/main.swift")" && cp "$RAIZ/trechos/06-main.swift" "Sources/serra/main.swift"
swift run serra
swift package describe
