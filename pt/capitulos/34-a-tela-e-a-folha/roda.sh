#!/bin/sh
# Swift One, 34-a-tela-e-a-folha
# Aplica os arquivos do capítulo, na ordem do livro, e roda os comandos.
RAIZ=$(cd "$(dirname "$0")" && pwd)
cd "$RAIZ/recepcao"
mkdir -p "$(dirname "Sources/Recepcao/RecepcaoView.swift")" && cp "$RAIZ/trechos/01-RecepcaoView.swift" "Sources/Recepcao/RecepcaoView.swift"
mkdir -p "$(dirname "Sources/Recepcao/ChamadaView.swift")" && cp "$RAIZ/trechos/02-ChamadaView.swift" "Sources/Recepcao/ChamadaView.swift"
mkdir -p "$(dirname "Sources/Recepcao/ConferenciaView.swift")" && cp "$RAIZ/trechos/03-ConferenciaView.swift" "Sources/Recepcao/ConferenciaView.swift"
mkdir -p "$(dirname "Sources/Recepcao/RecepcaoApp.swift")" && cp "$RAIZ/trechos/04-RecepcaoApp.swift" "Sources/Recepcao/RecepcaoApp.swift"
# o livro roda `swift run`, que abre a janela (veja o README)
swift build
