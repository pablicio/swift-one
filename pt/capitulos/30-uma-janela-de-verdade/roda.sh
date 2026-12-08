#!/bin/sh
# Swift One, 30-uma-janela-de-verdade
# Aplica os arquivos do capítulo, na ordem do livro, e roda os comandos.
RAIZ=$(cd "$(dirname "$0")" && pwd)
cd "$RAIZ/serra"
# no seu sistema, fora do contêiner: sudo apt install libgtk-4-dev
# no seu sistema, fora do contêiner: winget install --id Microsoft.WindowsSDK.10.0.17763
mkdir -p "$(dirname ".devcontainer/devcontainer.json")" && cp "$RAIZ/trechos/01-devcontainer.json" ".devcontainer/devcontainer.json"
mkdir -p "$(dirname ".devcontainer/gtk.sh")" && cp "$RAIZ/trechos/02-gtk.sh" ".devcontainer/gtk.sh"
# no seu sistema, fora do contêiner: gtk4-broadwayd :5
# no seu sistema, fora do contêiner: export GDK_BACKEND=broadway BROADWAY_DISPLAY=:5
cd ..
mkdir -p recepcao
cd recepcao
mkdir -p "$(dirname "Package.swift")" && cp "$RAIZ/trechos/03-Package.swift" "Package.swift"
mkdir -p "$(dirname "Sources/Recepcao/RecepcaoApp.swift")" && cp "$RAIZ/trechos/04-RecepcaoApp.swift" "Sources/Recepcao/RecepcaoApp.swift"
# o livro roda `swift run`, que abre a janela (veja o README)
swift build
mkdir -p "$(dirname "Sources/Recepcao/RecepcaoApp.swift")" && cp "$RAIZ/trechos/05-RecepcaoApp.swift" "Sources/Recepcao/RecepcaoApp.swift"
# o livro roda `swift run`, que abre a janela (veja o README)
swift build
