
#' Dados de acessos mensais de academias
#'
#' Conjunto de dados com os registros mensais de acessos de academias
#' nos anos de 2023, 2024 e 2025, associados às informações cadastrais
#' de cada unidade.
#'
#' Os dados originais foram disponibilizados em arquivos CSV contendo
#' os registros anuais de acessos e o cadastro das academias.
#'
#' Os meses sem registro são preservados como NA, e não substituídos
#' por zero, pois a ausência de informação não significa ausência
#' de acessos. Dessa forma, os totais e as médias são calculados
#' considerando apenas os valores disponíveis.
#'
#' @format Uma tibble com 324 linhas e 8 variáveis:
#' \describe{
#'   \item{codigo}{Código identificador da academia.}
#'   \item{nome}{Nome da academia.}
#'   \item{plano}{Categoria do plano da academia.}
#'   \item{area_m2}{Área da academia em metros quadrados.}
#'   \item{ano}{Ano do registro.}
#'   \item{mes}{Mês do registro, ordenado cronologicamente.}
#'   \item{acessos}{Quantidade mensal de acessos registrados.}
#'   \item{medida_relativa}{Quantidade de acessos por metro quadrado.}
#' }
#'
#' @source Arquivos CSV disponibilizados para o projeto, armazenados
#' em \code{inst/extdata/}.
#'
#' @examples
#' data("acessos")
#' print(acessos)
"acessos"
