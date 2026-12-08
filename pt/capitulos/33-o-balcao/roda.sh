#!/bin/sh
# Swift One, 33-o-balcao
# Aplica os arquivos do capítulo, na ordem do livro, e roda os comandos.
RAIZ=$(cd "$(dirname "$0")" && pwd)
cd "$RAIZ/recepcao"
mkdir -p "$(dirname "Sources/Recepcao/BalcaoView.swift")" && cp "$RAIZ/trechos/01-BalcaoView.swift" "Sources/Recepcao/BalcaoView.swift"
mkdir -p "$(dirname "Sources/Recepcao/ChamadaView.swift")" && cp "$RAIZ/trechos/02-ChamadaView.swift" "Sources/Recepcao/ChamadaView.swift"
# o livro roda `swift run`, que abre a janela (veja o README)
swift build
