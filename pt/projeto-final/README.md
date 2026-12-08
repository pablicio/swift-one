# Projeto final — Swift One

## serra/

O pacote da fila do Ambulatório Serra Nova, no estado do fim do livro.

```bash
cd serra
swift run provas
swift test
swift run serra lista manha.txt
swift run serra conferir manha.txt papel.txt
```

## recepcao/

A tela da recepção, em SwiftCrossUI. Ela lê `../serra/manha.txt` e
`../serra/papel.txt`, por isso mantenha as duas pastas lado a lado.

```bash
cd recepcao
swift run
```

No Docker, sem monitor, veja a janela pelo Broadway (README da raiz).

## app-ios/Recepcao/

Os arquivos do app de iPhone em SwiftUI, montados como os capítulos 42
a 47 ensinam: as telas da recepção com `import SwiftUI`, o `Recurso`
que lê os arquivos embutidos no app e as cópias de `manha.txt` e
`papel.txt`. Para usar, crie um projeto de app iOS no Xcode, arraste
estes arquivos para ele e marque os dois `.txt` como recursos do alvo.

Esta pasta não foi compilada: ela exige um Mac com o Xcode 26. As
telas são as mesmas da `recepcao/`, conferidas no Linux, com as trocas
que o capítulo 42 descreve.
