#!/bin/sh
# Swift One, 24-arquivos-e-json
# Aplica os arquivos do capítulo, na ordem do livro, e roda os comandos.
RAIZ=$(cd "$(dirname "$0")" && pwd)
cd "$RAIZ/serra"
mkdir -p "$(dirname "ensaio.swift")" && cp "$RAIZ/trechos/01-ensaio.swift" "ensaio.swift"
swift ensaio.swift
mkdir -p "$(dirname "ensaio.swift")" && cp "$RAIZ/trechos/02-ensaio.swift" "ensaio.swift"
swift ensaio.swift
mkdir -p "$(dirname "ensaio.swift")" && cp "$RAIZ/trechos/03-ensaio.swift" "ensaio.swift"
swift ensaio.swift
mkdir -p "$(dirname "ensaio.swift")" && cp "$RAIZ/trechos/04-ensaio.swift" "ensaio.swift"
swift ensaio.swift
mkdir -p "$(dirname "ensaio.swift")" && cp "$RAIZ/trechos/05-ensaio.swift" "ensaio.swift"
swift ensaio.swift
mkdir -p "$(dirname "Sources/SerraCore/Arquivo.swift")" && cp "$RAIZ/trechos/06-Arquivo.swift" "Sources/SerraCore/Arquivo.swift"
mkdir -p "$(dirname "Sources/serra/main.swift")" && cp "$RAIZ/trechos/07-main.swift" "Sources/serra/main.swift"
swift run serra
rm fila.json
mkdir -p "$(dirname "ensaio.swift")" && cp "$RAIZ/trechos/08-ensaio.swift" "ensaio.swift"
swift ensaio.swift
