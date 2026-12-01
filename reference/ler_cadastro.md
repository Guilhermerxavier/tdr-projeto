# Le os dados cadastrais das academias

Importa o arquivo cadastro.csv armazenado em inst/extdata/. Define
explicitamente os tipos das colunas e a codificacao original do arquivo.

## Usage

``` r
ler_cadastro()
```

## Value

Um tibble com os dados cadastrais das academias.

## Examples

``` r
ler_cadastro()
#> # A tibble: 10 × 4
#>    codigo nome                   plano   area_m2
#>    <chr>  <chr>                  <chr>     <dbl>
#>  1 AC01   Academia Mercês        Premium    1828
#>  2 AC02   Academia Sítio Cercado Premium     421
#>  3 AC03   Academia Guaíra        Premium    1686
#>  4 AC04   Academia Umbará        Popular     728
#>  5 AC05   Academia Água Verde    Popular     908
#>  6 AC06   Academia Pilarzinho    Popular     425
#>  7 AC07   Academia Capão Raso    Premium     573
#>  8 AC08   Academia Tatuquara     Premium    1363
#>  9 AC09   Academia Rebouças      Popular     427
#> 10 AC10   Academia Juvevê        Popular    1343
```
