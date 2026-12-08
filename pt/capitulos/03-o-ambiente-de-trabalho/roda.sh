#!/bin/sh
# Swift One, 03-o-ambiente-de-trabalho
# Aplica os arquivos do capítulo, na ordem do livro, e roda os comandos.
RAIZ=$(cd "$(dirname "$0")" && pwd)
cd "$RAIZ/serra"
mkdir -p "$(dirname ".devcontainer/devcontainer.json")" && cp "$RAIZ/trechos/01-devcontainer.json" ".devcontainer/devcontainer.json"
# no seu sistema, fora do contêiner: docker run -it --rm --cap-add=SYS_PTRACE \
# no seu sistema, fora do contêiner: wsl --install -d Ubuntu
# no seu sistema, fora do contêiner: code .
# no seu sistema, fora do contêiner: sudo apt update
# no seu sistema, fora do contêiner: sudo apt install -y curl tar gzip ca-certificates gnupg2
# no seu sistema, fora do contêiner: curl -O https://download.swift.org/swiftly/linux/\
# no seu sistema, fora do contêiner: tar zxf swiftly-$(uname -m).tar.gz
# no seu sistema, fora do contêiner: ./swiftly init --quiet-shell-followup
# no seu sistema, fora do contêiner: . "${SWIFTLY_HOME_DIR:-$HOME/.local/share/swiftly}/env.sh"
# no seu sistema, fora do contêiner: hash -r
# no seu sistema, fora do contêiner: sudo apt-get -y install binutils git unzip zip libc6-dev \
# no seu sistema, fora do contêiner: swiftly install 6.4
# no seu sistema, fora do contêiner: swiftly use 6.4
# no seu sistema, fora do contêiner: swiftly list
# no seu sistema, fora do contêiner: curl -O https://download.swift.org/swiftly/darwin/swiftly.pkg
# no seu sistema, fora do contêiner: installer -pkg swiftly.pkg -target CurrentUserHomeDirectory
# no seu sistema, fora do contêiner: ~/.swiftly/bin/swiftly init --quiet-shell-followup
# no seu sistema, fora do contêiner: . "${SWIFTLY_HOME_DIR:-$HOME/.swiftly}/env.sh"
# no seu sistema, fora do contêiner: hash -r
# no seu sistema, fora do contêiner: winget install --id Swift.Toolchain -e --source winget
swift --version
cd ..
mkdir -p teste-ambiente
cd teste-ambiente
swift package init --name Teste --type executable
swift run
cd ..
rm -r teste-ambiente
mkdir -p teste-ambiente
cd teste-ambiente
swift package init --name Prova --type library
swift test
cd ..
rm -r teste-ambiente
cd serra
swift format --version
# no seu sistema, fora do contêiner: which swiftc sourcekit-lsp lldb
