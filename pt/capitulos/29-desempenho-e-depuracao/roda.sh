#!/bin/sh
# Swift One, 29-desempenho-e-depuracao
# Aplica os arquivos do capítulo, na ordem do livro, e roda os comandos.
RAIZ=$(cd "$(dirname "$0")" && pwd)
cd "$RAIZ/serra"
mkdir -p "$(dirname "ensaio.swift")" && cp "$RAIZ/trechos/01-ensaio.swift" "ensaio.swift"
swift ensaio.swift
mkdir -p "$(dirname "ensaio.swift")" && cp "$RAIZ/trechos/02-ensaio.swift" "ensaio.swift"
swift ensaio.swift
mkdir -p "$(dirname "ensaio.swift")" && cp "$RAIZ/trechos/03-ensaio.swift" "ensaio.swift"
swift ensaio.swift
swift build
mkdir -p "$(dirname "comandos.txt")" && cp "$RAIZ/trechos/04-comandos.txt" "comandos.txt"
lldb -b -s comandos.txt .build/debug/serra
rm comandos.txt
mkdir -p "$(dirname "ensaio.swift")" && cp "$RAIZ/trechos/05-ensaio.swift" "ensaio.swift"
swift ensaio.swift
swiftc -O ensaio.swift -o ensaio-rapido
./ensaio-rapido
rm ensaio-rapido
mkdir -p "$(dirname "ensaio.swift")" && cp "$RAIZ/trechos/06-ensaio.swift" "ensaio.swift"
swift ensaio.swift
mkdir -p "$(dirname "ensaio.swift")" && cp "$RAIZ/trechos/07-ensaio.swift" "ensaio.swift"
swift ensaio.swift
swift format lint --recursive Sources
swift format --in-place --recursive Sources
