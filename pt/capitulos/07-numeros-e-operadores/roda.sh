#!/bin/sh
# Swift One, 07-numeros-e-operadores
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
mkdir -p "$(dirname "ensaio.swift")" && cp "$RAIZ/trechos/06-ensaio.swift" "ensaio.swift"
swift ensaio.swift
mkdir -p "$(dirname "ensaio.swift")" && cp "$RAIZ/trechos/07-ensaio.swift" "ensaio.swift"
swift ensaio.swift
mkdir -p "$(dirname "ensaio.swift")" && cp "$RAIZ/trechos/08-ensaio.swift" "ensaio.swift"
swift ensaio.swift
mkdir -p "$(dirname "ensaio.swift")" && cp "$RAIZ/trechos/09-ensaio.swift" "ensaio.swift"
swift ensaio.swift
mkdir -p "$(dirname "ensaio.swift")" && cp "$RAIZ/trechos/10-ensaio.swift" "ensaio.swift"
swift ensaio.swift
