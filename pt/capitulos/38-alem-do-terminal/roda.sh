#!/bin/sh
# Swift One, 38-alem-do-terminal
# Aplica os arquivos do capítulo, na ordem do livro, e roda os comandos.
RAIZ=$(cd "$(dirname "$0")" && pwd)
cd "$RAIZ/serra"
mkdir -p "$(dirname ".gitignore.txt")" && cp "$RAIZ/trechos/01-.gitignore.txt" ".gitignore.txt"
rm .gitignore.txt
