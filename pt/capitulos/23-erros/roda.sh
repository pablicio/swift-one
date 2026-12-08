#!/bin/sh
# Swift One, 23-erros
# Aplica os arquivos do capítulo, na ordem do livro, e roda os comandos.
RAIZ=$(cd "$(dirname "$0")" && pwd)
cd "$RAIZ/serra"
mkdir -p "$(dirname "ensaio.swift")" && cp "$RAIZ/trechos/01-ensaio.swift" "ensaio.swift"
swift ensaio.swift
mkdir -p "$(dirname "ensaio.swift")" && cp "$RAIZ/trechos/02-ensaio.swift" "ensaio.swift"
# falha: o capítulo mostra este erro
swift ensaio.swift || echo "(erro esperado: o capítulo mostra esta falha)"
mkdir -p "$(dirname "ensaio.swift")" && cp "$RAIZ/trechos/03-ensaio.swift" "ensaio.swift"
swift ensaio.swift
mkdir -p "$(dirname "ensaio.swift")" && cp "$RAIZ/trechos/04-ensaio.swift" "ensaio.swift"
swift ensaio.swift
mkdir -p "$(dirname "ensaio.swift")" && cp "$RAIZ/trechos/05-ensaio.swift" "ensaio.swift"
swift ensaio.swift
mkdir -p "$(dirname "manha.txt")" && cp "$RAIZ/trechos/06-manha.txt" "manha.txt"
mkdir -p "$(dirname "Sources/SerraCore/Leitor.swift")" && cp "$RAIZ/trechos/07-Leitor.swift" "Sources/SerraCore/Leitor.swift"
mkdir -p "$(dirname "Sources/serra/main.swift")" && cp "$RAIZ/trechos/08-main.swift" "Sources/serra/main.swift"
swift run serra
