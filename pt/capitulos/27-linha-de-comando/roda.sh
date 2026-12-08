#!/bin/sh
# Swift One, 27-linha-de-comando
# Aplica os arquivos do capítulo, na ordem do livro, e roda os comandos.
RAIZ=$(cd "$(dirname "$0")" && pwd)
cd "$RAIZ/serra"
mkdir -p "$(dirname "ensaio.swift")" && cp "$RAIZ/trechos/01-ensaio.swift" "ensaio.swift"
swift ensaio.swift lista manha.txt
mkdir -p "$(dirname "ensaio.swift")" && cp "$RAIZ/trechos/02-ensaio.swift" "ensaio.swift"
swift ensaio.swift 2>/dev/null
mkdir -p "$(dirname "ensaio.swift")" && cp "$RAIZ/trechos/03-ensaio.swift" "ensaio.swift"
printf 'Davi\nInês\n' | swift ensaio.swift
mkdir -p "$(dirname "ensaio.swift")" && cp "$RAIZ/trechos/04-ensaio.swift" "ensaio.swift"
TURNO=tarde swift ensaio.swift
mkdir -p "$(dirname "Sources/serra/main.swift")" && cp "$RAIZ/trechos/05-main.swift" "Sources/serra/main.swift"
mkdir -p "$(dirname "papel.txt")" && cp "$RAIZ/trechos/06-papel.txt" "papel.txt"
swift run serra lista manha.txt
swift run serra conferir manha.txt papel.txt
swift run serra
.build/debug/serra conferir manha.txt papel.txt > /dev/null; echo $?
.build/debug/serra conferir nao.txt papel.txt 2>/dev/null; echo $?
swift build -c release
.build/release/serra conferir manha.txt papel.txt
swift build -c release --static-swift-stdlib
