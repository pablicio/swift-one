# Swift One

<p align="center">
  <a href="../README.md"><img src="https://img.shields.io/badge/PT-Português-6b7280?style=for-the-badge" alt="Português"></a>
  &nbsp;
  <a href="README.md"><img src="https://img.shields.io/badge/EN-English-1D4ED8?style=for-the-badge" alt="English"></a>
</p>

<p align="center">
  <a href="https://www.pensarbem.com.br/swift-one"><img src="../docs/covers/swift-one-en.png" alt="Capa Swift One" width="280"></a>
</p>


From the first `print` to the queue emptiness cannot crash. Swift, the reception desk in SwiftCrossUI, the iPhone app in the final project.

<p align="center">
  <a href="https://www.pensarbem.com.br/swift-one"><img src="https://img.shields.io/badge/Preview-Pensar_Bem-009739?style=for-the-badge" alt="Preview"></a>
  <a href="https://www.amazon.com.br/dp/B0HPKXYL7Y"><img src="https://img.shields.io/badge/Amazon-buy-FF9900?style=for-the-badge" alt="Amazon"></a>
</p>

## Architecture

```mermaid
flowchart LR
  FILA[Fila] --> APP[App Swift]
  APP --> TELA[Recepção]
```


## Run this

The book is at pensarbem.com.br. This folder is the lab: code from each page, in chapter order. Open `../pt`, build the image, start a shell.

```bash
cd ../pt
docker build -t book .
docker run --rm -it -v "${PWD}:/projeto" book bash
```

In PowerShell the volume is `"${PWD}:/projeto"`. If `projeto-final/` (or `projeto/`) is there, that is the system at the last chapter.


Portuguese sources are in [`pt/`](../pt/). `capitulos/` follows the book. `projeto-final/`, if it's there, is the system at the last chapter.

## How this book connects

- **[Kotlin One](../../kotlin-one/en/README.md)** — the same mobile problem on the JVM
- **[Dart One](../../dart-one/en/README.md)** — Flutter, Mobile One's third path

## License

Companion code is MIT (Thiago Nogueira / Editora Pensar Bem). Book text, covers and art belong to the publisher.

— [Editora Pensar Bem](https://www.pensarbem.com.br) · [technology catalog](https://www.pensarbem.com.br/tecnologia)
