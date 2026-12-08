#!/bin/sh
# Swift One, 40-o-dia-4
# Aplica os arquivos do capítulo, na ordem do livro, e roda os comandos.
RAIZ=$(cd "$(dirname "$0")" && pwd)
cd "$RAIZ/serra"
mkdir -p "$(dirname "manha.txt")" && cp "$RAIZ/trechos/01-manha.txt" "manha.txt"
mkdir -p "$(dirname "papel.txt")" && cp "$RAIZ/trechos/02-papel.txt" "papel.txt"
swift run provas
swift test
swift run serra lista manha.txt
swift run serra conferir manha.txt papel.txt
mkdir -p "$(dirname "ensaio.swift")" && cp "$RAIZ/trechos/03-ensaio.swift" "ensaio.swift"
swift ensaio.swift
mkdir -p "$(dirname "papel.txt")" && cp "$RAIZ/trechos/04-papel.txt" "papel.txt"
swift run serra conferir manha.txt papel.txt
mkdir -p "$(dirname "papel.txt")" && cp "$RAIZ/trechos/05-papel.txt" "papel.txt"
ls
