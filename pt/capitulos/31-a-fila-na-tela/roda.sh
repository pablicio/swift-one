#!/bin/sh
# Swift One, 31-a-fila-na-tela
# Aplica os arquivos do capítulo, na ordem do livro, e roda os comandos.
RAIZ=$(cd "$(dirname "$0")" && pwd)
cd "$RAIZ/recepcao"
mkdir -p "$(dirname "../serra/Package.swift")" && cp "$RAIZ/trechos/01-Package.swift" "../serra/Package.swift"
mkdir -p "$(dirname "Package.swift")" && cp "$RAIZ/trechos/02-Package.swift" "Package.swift"
mkdir -p "$(dirname "Sources/Recepcao/Carga.swift")" && cp "$RAIZ/trechos/03-Carga.swift" "Sources/Recepcao/Carga.swift"
mkdir -p "$(dirname "Sources/Recepcao/Linha.swift")" && cp "$RAIZ/trechos/04-Linha.swift" "Sources/Recepcao/Linha.swift"
mkdir -p "$(dirname "Sources/Recepcao/FilaView.swift")" && cp "$RAIZ/trechos/05-FilaView.swift" "Sources/Recepcao/FilaView.swift"
mkdir -p "$(dirname "Sources/Recepcao/RecepcaoApp.swift")" && cp "$RAIZ/trechos/06-RecepcaoApp.swift" "Sources/Recepcao/RecepcaoApp.swift"
# o livro roda `swift run`, que abre a janela (veja o README)
swift build
mkdir -p "$(dirname "Sources/Recepcao/Estilo.swift")" && cp "$RAIZ/trechos/07-Estilo.swift" "Sources/Recepcao/Estilo.swift"
mkdir -p "$(dirname "Sources/Recepcao/Componentes.swift")" && cp "$RAIZ/trechos/08-Componentes.swift" "Sources/Recepcao/Componentes.swift"
mkdir -p "$(dirname "Sources/Recepcao/Linha.swift")" && cp "$RAIZ/trechos/09-Linha.swift" "Sources/Recepcao/Linha.swift"
mkdir -p "$(dirname "Sources/Recepcao/FilaView.swift")" && cp "$RAIZ/trechos/10-FilaView.swift" "Sources/Recepcao/FilaView.swift"
mkdir -p "$(dirname "Sources/Recepcao/RecepcaoApp.swift")" && cp "$RAIZ/trechos/11-RecepcaoApp.swift" "Sources/Recepcao/RecepcaoApp.swift"
# o livro roda `swift run`, que abre a janela (veja o README)
swift build
