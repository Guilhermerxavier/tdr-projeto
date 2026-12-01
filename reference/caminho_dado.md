# Localiza um arquivo de dados do pacote

Retorna o caminho de um arquivo armazenado em `inst/extdata/`.

## Usage

``` r
caminho_dado(arquivo)
```

## Arguments

- arquivo:

  Nome do arquivo que sera localizado. Deve ser uma string nao vazia.

## Value

Um caminho absoluto para o arquivo.

## Examples

``` r
caminho_dado("cadastro.csv")
#> [1] "/home/runner/work/_temp/Library/academias/extdata/cadastro.csv"
```
