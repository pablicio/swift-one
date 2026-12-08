#!/bin/sh
# Swift One, 25-testes
# Aplica os arquivos do capítulo, na ordem do livro, e roda os comandos.
RAIZ=$(cd "$(dirname "$0")" && pwd)
cd "$RAIZ/serra"
mkdir -p "$(dirname "Package.swift")" && cp "$RAIZ/trechos/01-Package.swift" "Package.swift"
mkdir -p "$(dirname "Sources/provas/main.swift")" && cp "$RAIZ/trechos/02-main.swift" "Sources/provas/main.swift"
swift run provas
swift run provas
mkdir -p "$(dirname "Sources/provas/main.swift")" && cp "$RAIZ/trechos/03-main.swift" "Sources/provas/main.swift"
swift run provas
