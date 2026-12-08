#!/bin/sh
# Swift One, 39-a-linha-6-4
# Aplica os arquivos do capítulo, na ordem do livro, e roda os comandos.
RAIZ=$(cd "$(dirname "$0")" && pwd)
cd "$RAIZ/serra"
swift --version
mkdir -p "$(dirname "ensaio.swift")" && cp "$RAIZ/trechos/01-ensaio.swift" "ensaio.swift"
swift ensaio.swift
# na linha 6.3 do Swift: swift ensaio.swift
# na linha 6.3 do Swift: swift build
# na linha 6.3 do Swift: swift run serra conferir manha.txt papel.txt
# no seu sistema, fora do contêiner: swiftly use 6.4
# no seu sistema, fora do contêiner: swiftly list
