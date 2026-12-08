#!/bin/sh
# Swift One, 04-primeiro-programa
# Aplica os arquivos do capítulo, na ordem do livro, e roda os comandos.
RAIZ=$(cd "$(dirname "$0")" && pwd)
cd "$RAIZ/serra"
mkdir -p "$(dirname "fila.swift")" && cp "$RAIZ/trechos/01-fila.swift" "fila.swift"
swift fila.swift
ls
mkdir -p "$(dirname "ensaio.swift")" && cp "$RAIZ/trechos/02-ensaio.swift" "ensaio.swift"
swift ensaio.swift
swiftc fila.swift -o fila
./fila
rm fila
mkdir -p "$(dirname "ensaio.swift")" && cp "$RAIZ/trechos/03-ensaio.swift" "ensaio.swift"
swift ensaio.swift
mkdir -p "$(dirname "ensaio.swift")" && cp "$RAIZ/trechos/04-ensaio.swift" "ensaio.swift"
# falha: o capítulo mostra este erro
swift ensaio.swift || echo "(erro esperado: o capítulo mostra esta falha)"
mkdir -p "$(dirname "ensaio.swift")" && cp "$RAIZ/trechos/05-ensaio.swift" "ensaio.swift"
# falha: o capítulo mostra este erro
swift ensaio.swift || echo "(erro esperado: o capítulo mostra esta falha)"
mkdir -p "$(dirname "ensaio.swift")" && cp "$RAIZ/trechos/06-ensaio.swift" "ensaio.swift"
# falha: o capítulo mostra este erro
swift ensaio.swift || echo "(erro esperado: o capítulo mostra esta falha)"
mkdir -p "$(dirname "ensaio.swift")" && cp "$RAIZ/trechos/07-ensaio.swift" "ensaio.swift"
swift ensaio.swift
mkdir -p "$(dirname "ensaio.swift")" && cp "$RAIZ/trechos/08-ensaio.swift" "ensaio.swift"
# falha: o capítulo mostra este erro
swift ensaio.swift || echo "(erro esperado: o capítulo mostra esta falha)"
