#!/bin/sh
# Swift One, 35-acabamento
# Aplica os arquivos do capítulo, na ordem do livro, e roda os comandos.
RAIZ=$(cd "$(dirname "$0")" && pwd)
cd "$RAIZ/recepcao"
mkdir -p "$(dirname "Sources/Recepcao/Estilo.swift")" && cp "$RAIZ/trechos/01-Estilo.swift" "Sources/Recepcao/Estilo.swift"
mkdir -p "$(dirname "Sources/Recepcao/RecepcaoApp.swift")" && cp "$RAIZ/trechos/02-RecepcaoApp.swift" "Sources/Recepcao/RecepcaoApp.swift"
mkdir -p "$(dirname "Sources/Recepcao/RecepcaoView.swift")" && cp "$RAIZ/trechos/03-RecepcaoView.swift" "Sources/Recepcao/RecepcaoView.swift"
# o livro roda `swift run`, que abre a janela (veja o README)
swift build
