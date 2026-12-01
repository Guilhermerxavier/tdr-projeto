# Le os dados anuais de acessos as academias

Importa um arquivo anual de acessos, preservando os codigos das
academias como texto e os valores mensais como inteiros.

## Usage

``` r
ler_acessos(ano)
```

## Arguments

- ano:

  Nome do arquivo anual que sera lido.

## Value

Uma tibble com o codigo da academia e os doze meses.

## Examples

``` r
if (FALSE) {
  ler_acessos("acessos_2023.csv")
}
```
