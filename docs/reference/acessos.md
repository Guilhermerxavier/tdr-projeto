# Dados de acessos mensais de academias

Conjunto de dados com os registros mensais de acessos de academias nos
anos de 2023, 2024 e 2025, associados às informações cadastrais de cada
unidade.

## Usage

``` r
acessos
```

## Format

Uma tibble com 324 linhas e 8 variáveis:

- codigo:

  Código identificador da academia.

- nome:

  Nome da academia.

- plano:

  Categoria do plano da academia.

- area_m2:

  Área da academia em metros quadrados.

- ano:

  Ano do registro.

- mes:

  Mês do registro, ordenado cronologicamente.

- acessos:

  Quantidade mensal de acessos registrados.

- medida_relativa:

  Quantidade de acessos por metro quadrado.

## Source

Arquivos CSV disponibilizados para o projeto, armazenados em
`inst/extdata/`.

## Details

Os dados originais foram disponibilizados em arquivos CSV contendo os
registros anuais de acessos e o cadastro das academias.

Os meses sem registro são preservados como NA, e não substituídos por
zero, pois a ausência de informação não significa ausência de acessos.
Dessa forma, os totais e as médias são calculados considerando apenas os
valores disponíveis.

## Examples

``` r
data("acessos")
print(acessos)
#> 9 unidades | Anos: 2023, 2024, 2025 | Meses sem registro: 12 
#> # A tibble: 324 × 8
#>    codigo nome            plano   area_m2   ano mes   acessos medida_relativa
#>    <chr>  <chr>           <chr>     <dbl> <int> <ord>   <int>           <dbl>
#>  1 AC01   Academia Mercês Premium    1828  2023 jan     12201            6.67
#>  2 AC01   Academia Mercês Premium    1828  2023 fev     11095            6.07
#>  3 AC01   Academia Mercês Premium    1828  2023 mar     14483            7.92
#>  4 AC01   Academia Mercês Premium    1828  2023 abr     10800            5.91
#>  5 AC01   Academia Mercês Premium    1828  2023 mai     10766            5.89
#>  6 AC01   Academia Mercês Premium    1828  2023 jun      9606            5.25
#>  7 AC01   Academia Mercês Premium    1828  2023 jul      9132            5.00
#>  8 AC01   Academia Mercês Premium    1828  2023 ago     12533            6.86
#>  9 AC01   Academia Mercês Premium    1828  2023 set     10051            5.50
#> 10 AC01   Academia Mercês Premium    1828  2023 out     11636            6.37
#> # ℹ 314 more rows
```
