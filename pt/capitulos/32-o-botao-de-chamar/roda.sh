#!/bin/sh
# Swift One, 32-o-botao-de-chamar
# Aplica os arquivos do capítulo, na ordem do livro, e roda os comandos.
RAIZ=$(cd "$(dirname "$0")" && pwd)
cd "$RAIZ/recepcao"
mkdir -p "$(dirname "../serra/Sources/SerraCore/Fila.swift")" && cp "$RAIZ/trechos/01-Fila.swift" "../serra/Sources/SerraCore/Fila.swift"
mkdir -p "$(dirname "../serra/Tests/SerraCoreTests/ChamadaTests.swift")" && cp "$RAIZ/trechos/02-ChamadaTests.swift" "../serra/Tests/SerraCoreTests/ChamadaTests.swift"
cd ../serra
swift test
cd ../recepcao
mkdir -p "$(dirname "Sources/Recepcao/ChamadaView.swift")" && cp "$RAIZ/trechos/03-ChamadaView.swift" "Sources/Recepcao/ChamadaView.swift"
mkdir -p "$(dirname "Sources/Recepcao/BotaoPrincipal.swift")" && cp "$RAIZ/trechos/04-BotaoPrincipal.swift" "Sources/Recepcao/BotaoPrincipal.swift"
mkdir -p "$(dirname "Sources/Recepcao/CartaoDaChamada.swift")" && cp "$RAIZ/trechos/05-CartaoDaChamada.swift" "Sources/Recepcao/CartaoDaChamada.swift"
mkdir -p "$(dirname "Sources/Recepcao/FilaView.swift")" && cp "$RAIZ/trechos/06-FilaView.swift" "Sources/Recepcao/FilaView.swift"
mkdir -p "$(dirname "Sources/Recepcao/RecepcaoApp.swift")" && cp "$RAIZ/trechos/07-RecepcaoApp.swift" "Sources/Recepcao/RecepcaoApp.swift"
# o livro roda `swift run`, que abre a janela (veja o README)
swift build
