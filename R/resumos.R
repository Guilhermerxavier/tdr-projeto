
#' Calcula a média sem produzir NaN quando todos os valores são ausentes
#'
#' @param x Vetor numérico.
#'
#' @return Média dos valores disponíveis ou NA_real_.
.media_valores <- function(x) {
  if (all(is.na(x))) {
    return(NA_real_)
  }

  mean(x, na.rm = TRUE)
}

#' Resume os acessos agrupados por uma variável
#'
#' @param dados Tabela de acessos da classe academias.
#' @param grupos Variáveis utilizadas para agrupamento.
#'
#' @return Uma tibble com os indicadores de acesso.
.resumir_acessos_por <- function(dados, grupos) {
  colunas <- c(
    "acessos",
    "medida_relativa",
    grupos
  )

  .validar_colunas(dados, colunas)

  dados |>
    dplyr::group_by(dplyr::across(dplyr::all_of(grupos))) |>
    dplyr::summarise(
      total_acessos = sum(acessos, na.rm = TRUE),
      media_acessos = .media_valores(acessos),
      media_medida_relativa = .media_valores(medida_relativa),
      meses_sem_registro = sum(is.na(acessos)),
      .groups = "drop"
    )
}

#' Resume os acessos por unidade
#'
#' @param dados Tabela de acessos da classe academias.
#'
#' @return Uma tibble com os indicadores agrupados por unidade.
#' @export
resumir_por_unidade <- function(dados) {
  .resumir_acessos_por(dados, c("codigo", "nome"))
}

#' Resume os acessos por categoria
#'
#' @param dados Tabela de acessos da classe academias.
#'
#' @return Uma tibble com os indicadores agrupados por plano.
#' @export
resumir_por_categoria <- function(dados) {
  .resumir_acessos_por(dados, "plano")
}

#' Resume os acessos por ano
#'
#' @param dados Tabela de acessos da classe academias.
#'
#' @return Uma tibble com os indicadores agrupados por ano.
#' @export
resumir_por_ano <- function(dados) {
  .resumir_acessos_por(dados, "ano")
}

#' Resume os acessos por mês
#'
#' @param dados Tabela de acessos da classe academias.
#'
#' @return Uma tibble com os indicadores agrupados por mês.
#' @export
resumir_por_mes <- function(dados) {
  .resumir_acessos_por(dados, "mes")
}
