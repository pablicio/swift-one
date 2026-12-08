#!/bin/sh
# Swift One, 22-a-fila-da-isaura
# Aplica os arquivos do capítulo, na ordem do livro, e roda os comandos.
RAIZ=$(cd "$(dirname "$0")" && pwd)
cd "$RAIZ/serra"
mkdir -p "$(dirname "Sources/SerraCore/Chamada.swift")" && cp "$RAIZ/trechos/01-Chamada.swift" "Sources/SerraCore/Chamada.swift"
mkdir -p "$(dirname "Sources/serra/main.swift")" && cp "$RAIZ/trechos/02-main.swift" "Sources/serra/main.swift"
swift run serra
mkdir -p "$(dirname "Sources/SerraCore/Conferencia.swift")" && cp "$RAIZ/trechos/03-Conferencia.swift" "Sources/SerraCore/Conferencia.swift"
mkdir -p "$(dirname "Sources/serra/main.swift")" && cp "$RAIZ/trechos/04-main.swift" "Sources/serra/main.swift"
swift run serra
mkdir -p "$(dirname "Sources/SerraCore/Relatorio.swift")" && cp "$RAIZ/trechos/05-Relatorio.swift" "Sources/SerraCore/Relatorio.swift"
swift run serra
