#!/bin/sh
# Swift One, 26-swift-testing
# Aplica os arquivos do capítulo, na ordem do livro, e roda os comandos.
RAIZ=$(cd "$(dirname "$0")" && pwd)
cd "$RAIZ/serra"
mkdir -p "$(dirname "Package.swift")" && cp "$RAIZ/trechos/01-Package.swift" "Package.swift"
mkdir -p "$(dirname "Tests/SerraCoreTests/PacienteTests.swift")" && cp "$RAIZ/trechos/02-PacienteTests.swift" "Tests/SerraCoreTests/PacienteTests.swift"
swift test
mkdir -p "$(dirname "Tests/SerraCoreTests/ErradoTests.swift")" && cp "$RAIZ/trechos/03-ErradoTests.swift" "Tests/SerraCoreTests/ErradoTests.swift"
swift test --filter nomeErrado
rm Tests/SerraCoreTests/ErradoTests.swift
mkdir -p "$(dirname "Tests/SerraCoreTests/LeitorTests.swift")" && cp "$RAIZ/trechos/04-LeitorTests.swift" "Tests/SerraCoreTests/LeitorTests.swift"
swift test --filter LeitorTests
mkdir -p "$(dirname "Tests/SerraCoreTests/ConferenciaTests.swift")" && cp "$RAIZ/trechos/05-ConferenciaTests.swift" "Tests/SerraCoreTests/ConferenciaTests.swift"
swift test
mkdir -p "$(dirname "Tests/SerraCoreTests/AntigoTests.swift")" && cp "$RAIZ/trechos/06-AntigoTests.swift" "Tests/SerraCoreTests/AntigoTests.swift"
swift test --filter AntigoTests
rm Tests/SerraCoreTests/AntigoTests.swift
swift test --enable-code-coverage
