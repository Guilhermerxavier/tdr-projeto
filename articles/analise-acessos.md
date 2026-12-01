# Análise dos acessos às academias

## 1 Os dados

Este trabalho apresenta uma análise dos acessos mensais a academias,
utilizando dados simulados para o login `guilhermerxavier`, referentes
aos anos de 2023, 2024 e 2025.

O conjunto de dados contém registros mensais de acessos associados às
informações cadastrais das unidades, incluindo nome, categoria do plano
e área física em metros quadrados.

O cadastro possui 10 unidades. Entretanto, nem todas apresentam
registros de acesso no período analisado.

A unidade sem medições é **Academia Pilarzinho**, identificada pelo
código AC06.

A tabela arrumada apresenta 324 observações, distribuídas entre as
unidades com registros, os três anos e os doze meses.

A conferência dos dados pode ser realizada por meio do resumo anual:

``` r

resumo_ano <- resumir_por_ano(acessos)

knitr::kable(
  resumo_ano,
  digits = 2
)
```

|  ano | total_acessos | media_acessos | media_medida_relativa | meses_sem_registro |
|-----:|--------------:|--------------:|----------------------:|-------------------:|
| 2023 |        949730 |       9220.68 |                  9.11 |                  5 |
| 2024 |        937759 |       9016.91 |                  9.00 |                  4 |
| 2025 |        907869 |       8646.37 |                  8.65 |                  3 |

Tabela 1: Conferência dos registros anuais de acessos

Foram identificados 12 meses sem registro no conjunto de dados. Esses
valores foram preservados como `NA`, conforme a decisão adotada na Lista
03.

Essa decisão é importante porque a ausência de informação não significa
necessariamente que não houve acessos. Portanto, os valores ausentes não
foram substituídos por zero. Os totais e as médias consideram somente os
registros disponíveis, enquanto a quantidade de meses sem registro
permanece informada nos resumos.

## 2 Sazonalidade

Para investigar a sazonalidade dos acessos, foi utilizada a média mensal
da medida relativa, calculada pela divisão da quantidade de acessos pela
área da academia, em metros quadrados.

A função
[`resumir_por_mes()`](https://guilhermerxavier.github.io/tdr-projeto/reference/resumir_por_mes.md)
permite obter a média dessa medida para cada mês, considerando os anos e
as unidades disponíveis.

``` r

resumo_mes <- resumir_por_mes(acessos)

mes_maior <- resumo_mes$mes[which.max(
  resumo_mes$media_medida_relativa
)]

mes_menor <- resumo_mes$mes[which.min(
  resumo_mes$media_medida_relativa
)]

maior_media <- max(
  resumo_mes$media_medida_relativa,
  na.rm = TRUE
)

menor_media <- min(
  resumo_mes$media_medida_relativa,
  na.rm = TRUE
)
```

O mês com maior média da medida relativa foi **mar**, com valor de 10,49
acessos por metro quadrado.

Por outro lado, o mês com menor média foi **dez**, com 7,41 acessos por
metro quadrado.

A Figura 1 apresenta a distribuição mensal da média da medida relativa.

``` r

barplot(
  height = resumo_mes$media_medida_relativa,
  names.arg = as.character(resumo_mes$mes),
  xlab = "Mês",
  ylab = "Média de acessos por metro quadrado",
  main = "Sazonalidade dos acessos às academias",
  las = 2
)
```

![](analise-acessos_files/figure-html/fig-sazonalidade-1.png)

Figura 1: Média mensal da medida relativa de acessos por metro quadrado.

A visualização permite comparar o comportamento mensal da medida
relativa, identificando os períodos de maior e menor intensidade de
utilização das academias.

## 3 Variação entre 2023 e 2025

Para avaliar a variação entre o primeiro e o último ano da série, foram
utilizadas as médias anuais da medida relativa, obtidas por meio da
função
[`resumir_por_ano()`](https://guilhermerxavier.github.io/tdr-projeto/reference/resumir_por_ano.md).

A variação percentual foi calculada comparando a média de 2025 com a
média de 2023.

``` r

media_2023 <- resumo_ano$media_medida_relativa[
  resumo_ano$ano == 2023
]

media_2025 <- resumo_ano$media_medida_relativa[
  resumo_ano$ano == 2025
]

variacao_percentual <- (
  (media_2025 - media_2023) / media_2023
) * 100
```

Entre 2023 e 2025, a média da medida relativa apresentou uma variação de
**-5,02%**.

Um resultado negativo representa redução da média da medida relativa no
período, enquanto um resultado positivo representa aumento.

## 4 Diferenças entre categorias

Por fim, foram comparadas as categorias de planos das academias,
utilizando a média da medida relativa em cada categoria.

A função
[`resumir_por_categoria()`](https://guilhermerxavier.github.io/tdr-projeto/reference/resumir_por_categoria.md)
permite realizar essa comparação considerando os registros disponíveis.

``` r

resumo_categoria <- resumir_por_categoria(acessos)

knitr::kable(
  resumo_categoria,
  digits = 2
)
```

| plano   | total_acessos | media_acessos | media_medida_relativa | meses_sem_registro |
|:--------|--------------:|--------------:|----------------------:|-------------------:|
| Popular |       1305330 |       9458.91 |                 10.79 |                  6 |
| Premium |       1490028 |       8563.38 |                  7.44 |                  6 |

Média da medida relativa por categoria de plano. {.table .caption-top}

``` r

categoria_maior <- resumo_categoria[
  which.max(resumo_categoria$media_medida_relativa),
]

categoria_menor <- resumo_categoria[
  which.min(resumo_categoria$media_medida_relativa),
]
```

A categoria com maior média da medida relativa foi **Popular**, com
10,79 acessos por metro quadrado.

A menor média foi observada na categoria **Premium**, com 7,44 acessos
por metro quadrado.

Essa comparação permite observar diferenças na intensidade de utilização
das academias entre as categorias de planos.
