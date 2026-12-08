#!/bin/sh
# Swift One, 37-o-modo-swift-5
# Aplica os arquivos do capítulo, na ordem do livro, e roda os comandos.
RAIZ=$(cd "$(dirname "$0")" && pwd)
cd "$RAIZ/recepcao"
cd ../serra
mkdir -p "$(dirname "ensaio.swift")" && cp "$RAIZ/trechos/01-ensaio.swift" "ensaio.swift"
swiftc -typecheck -swift-version 5 ensaio.swift
# falha: o capítulo mostra este erro
swiftc -typecheck -swift-version 6 ensaio.swift || echo "(erro esperado: o capítulo mostra esta falha)"
mkdir -p "$(dirname "ensaio.swift")" && cp "$RAIZ/trechos/02-ensaio.swift" "ensaio.swift"
swiftc -typecheck -swift-version 6 ensaio.swift
swift ensaio.swift
mkdir -p "$(dirname "placar.swift")" && cp "$RAIZ/trechos/03-placar.swift" "placar.swift"
# falha: o capítulo mostra este erro
swiftc -typecheck -strict-concurrency=complete placar.swift || echo "(erro esperado: o capítulo mostra esta falha)"
mkdir -p "$(dirname "ensaio.swift")" && cp "$RAIZ/trechos/04-ensaio.swift" "ensaio.swift"
swiftc -typecheck -swift-version 6 ensaio.swift
