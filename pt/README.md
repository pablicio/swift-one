# Swift One

<p align="center">
  <a href="../README.md"><img src="https://img.shields.io/badge/PT-Português-009739?style=for-the-badge" alt="Português"></a>
  &nbsp;
  <a href="../en/README.md"><img src="https://img.shields.io/badge/EN-English-6b7280?style=for-the-badge" alt="English"></a>
</p>


Do primeiro `print` à fila que o vazio não pode derrubar. Swift, a recepção em SwiftCrossUI, o app de iPhone no projeto final.

```mermaid
flowchart LR
  FILA[Fila] --> APP[App Swift]
  APP --> TELA[Recepção]
```


## Como acompanhar o livro

O e-book ensina; esta pasta deixa o programa rodando. Entre em `.`, construa a imagem e abra um terminal nela. Cada capítulo do livro tem uma pasta de exemplos — a versão do arquivo **naquele ponto da história**, não a versão final.

```bash
cd .
docker build -t livro .
docker run --rm -it -v "${PWD}:/projeto" livro bash
```

No PowerShell o volume é `"${PWD}:/projeto"`. O projeto final, quando existe, é o sistema inteiro no estado do último capítulo — útil para ver o desenho completo depois de ter construído as peças.


Documentação completa: [README da série](../README.md).
