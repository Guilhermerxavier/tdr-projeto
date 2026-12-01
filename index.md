# academias

![Banner de uma academia](reference/figures/banner-academias.png)

Banner de uma academia

[![R-CMD-check](https://github.com/Guilhermerxavier/tdr-projeto/actions/workflows/check-standard.yaml/badge.svg)](https://github.com/Guilhermerxavier/tdr-projeto/actions/workflows/check-standard.yaml)

[![pkgdown](https://github.com/Guilhermerxavier/tdr-projeto/actions/workflows/pkgdown.yaml/badge.svg)](https://github.com/Guilhermerxavier/tdr-projeto/actions/workflows/pkgdown.yaml)

O pacote **academias** organiza e analisa dados de acessos a academias
entre 2023 e 2025, permitindo investigar padrões de utilização,
diferenças entre categorias e variações ao longo do período.

## Instalação

O pacote pode ser instalado diretamente do GitHub:

``` r

# Instale o pak, caso ainda não esteja disponível
install.packages("pak")

# Instale o pacote academias
pak::pak("Guilhermerxavier/tdr-projeto")
```

## Dados

O pacote disponibiliza o conjunto de dados `acessos`, organizado em
formato tidy, com 324 observações e oito variáveis:

| Variável          | Descrição                             |
|-------------------|---------------------------------------|
| `codigo`          | Código de identificação da academia   |
| `nome`            | Nome da academia                      |
| `plano`           | Categoria do plano                    |
| `area_m2`         | Área da academia em metros quadrados  |
| `ano`             | Ano de referência                     |
| `mes`             | Mês de referência                     |
| `acessos`         | Quantidade de acessos registrados     |
| `medida_relativa` | Acessos em relação à área da academia |

Os dados abrangem os anos de 2023, 2024 e 2025. Os meses sem registro
são representados por `NA`, preservando a distinção entre ausência de
informação e ausência de acessos.

## Exemplo de uso

Após instalar e carregar o pacote, o conjunto de dados pode ser acessado
com:

``` r

library(academias)

data("acessos")

# Visualizar os dados
print(acessos)

# Resumir os acessos por unidade
resumir_por_unidade(acessos)

# Resumir os acessos por categoria
resumir_por_categoria(acessos)

# Resumir os acessos por ano
resumir_por_ano(acessos)

# Resumir os acessos por mês
resumir_por_mes(acessos)
```

## Análise dos dados

Uma análise detalhada dos dados, incluindo a sazonalidade, a variação
entre os anos e as diferenças entre categorias, está disponível na
vinheta do pacote:

``` r

vignette("analise-acessos", package = "academias")
```

## Testes e verificações

O pacote utiliza o **testthat** para testes automatizados e o **covr**
para avaliar a cobertura do código.

Resultados da verificação realizada durante o desenvolvimento:

- Cobertura dos testes: **100%**.
- Testes automatizados: **79 aprovados, nenhum erro, aviso ou teste
  ignorado**.
- `R CMD check`: **0 erros, 0 warnings e 0 notes**.

O workflow do GitHub Actions executa verificações automáticas em
diferentes sistemas operacionais e versões do R, incluindo macOS,
Windows e Ubuntu.

## Estrutura do projeto

- `R/`: funções de leitura, organização, resumo e métodos da classe.
- `data/`: conjunto de dados disponibilizado pelo pacote.
- `data-raw/`: código utilizado para gerar os dados.
- `inst/extdata/`: arquivos de dados originais.
- `tests/`: testes automatizados e snapshots.
- `vignettes/`: documentação e análise detalhada.

## Declaração de uso de inteligência artificial

Ferramentas de inteligência artificial generativa foram utilizadas como
apoio durante o desenvolvimento do projeto, especialmente na orientação
sobre programação em R, organização do pacote, elaboração de testes,
documentação e resolução de problemas técnicos. As decisões de
implementação, execução dos procedimentos e conferência dos resultados
foram realizadas durante o desenvolvimento do trabalho.

## Autor e manutenção

**Guilherme Rosa Xavier**

Autor e mantenedor do pacote.

## Licença

Este projeto está licenciado sob a licença MIT. Consulte o arquivo
`LICENSE` para obter mais informações.
