#' Localiza um arquivo de dados do pacote
#'
#' Retorna o caminho de um arquivo armazenado em
#' `inst/extdata/`.
#'
#' @param arquivo Nome do arquivo que sera localizado.
#' Deve ser uma string nao vazia.
#' @return Um caminho absoluto para o arquivo.
#' @examples
#' caminho_dado("cadastro.csv")
#' @export
caminho_dado <- function(arquivo) {
  if (!is.character(arquivo) || length(arquivo) != 1L ||
      is.na(arquivo) || !nzchar(arquivo)) {
    rlang::abort(
      "Informe um \u00fanico nome de arquivo v\u00e1lido.",
      class = "argumento_invalido"
    )
  }

  caminho <- system.file(
    "extdata", arquivo, package = "academias"
  )

  if (identical(caminho, "")) {
    rlang::abort(
      paste("Arquivo n\u00e3o encontrado:", arquivo),
      class = "arquivo_ausente"
    )
  }

  caminho
}

#' Le os dados anuais de acessos as academias
#'
#' Importa um arquivo anual de acessos, preservando os codigos
#' das academias como texto e os valores mensais como inteiros.
#'
#' @param ano Nome do arquivo anual que sera lido.
#'
#' @returns Uma tibble com o codigo da academia e os doze meses.
#'
#' @examples
#' if (FALSE) {
#'   ler_acessos("acessos_2023.csv")
#' }
#'
#' @export
ler_acessos <- function(ano) {

  if (!is.character(ano) || length(ano) != 1L ||
      is.na(ano) || !nzchar(ano)) {
    rlang::abort(
      "Informe um \u00fanico nome de arquivo v\u00e1lido.",
      class = "argumento_invalido"
    )
  }

  arquivo <- caminho_dado(ano)

  readr::read_delim(
    file = arquivo,
    delim = ";",
    col_types = readr::cols(
      codigo = readr::col_character(),
      .default = readr::col_integer()
    ),
    na = c("-", ""),
    locale = readr::locale(encoding = "UTF-8"),
    show_col_types = FALSE
  )
}


#' Le os dados cadastrais das academias
#'
#' Importa o arquivo cadastro.csv armazenado em inst/extdata/.
#' Define explicitamente os tipos das colunas e a codificacao
#' original do arquivo.
#'
#' @return Um tibble com os dados cadastrais das academias.
#' @examples
#' ler_cadastro()
#' @export
ler_cadastro <- function() {

  arquivo <- caminho_dado("cadastro.csv")

  readr::read_delim(
    file = arquivo,
    delim = ";",
    na = c("-", ""),
    locale = readr::locale(
      decimal_mark = ".",
      encoding = "ISO-8859-1"
    ),
    col_types = readr::cols(
      codigo = readr::col_character(),
      nome = readr::col_character(),
      plano = readr::col_character(),
      area_m2 = readr::col_double()
    ),
    show_col_types = FALSE
  )
}



#' Arruma os dados de acessos das academias
#'
#' Empilha os dados dos tres anos, transforma os meses em linhas,
#' junta o cadastro e calcula a medida relativa pela area.
#'
#' @return Uma tabela da classe `academias`, que também mantém
#' as classes de uma tibble.
#' @examples
#' if (FALSE) {
#'   arrumar_acessos()
#' }
#' @export
arrumar_acessos <- function() {

  arquivos <- c(
    "acessos_2023.csv",
    "acessos_2024.csv",
    "acessos_2025.csv"
  )

  dados <- lapply(arquivos, function(arquivo) {
    tabela <- ler_acessos(arquivo)

    ano <- as.integer(
      sub("acessos_(\\d{4})\\.csv", "\\1", arquivo)
    )

    dplyr::mutate(tabela, ano = ano)
  })

    cadastro <- ler_cadastro()

  resultado <- .arrumar_tabelas(dados, cadastro)

  class(resultado) <- c("academias", class(resultado))

  resultado
}

.arrumar_tabelas <- function(dados, cadastro) {

  meses <- c(
    "jan", "fev", "mar", "abr", "mai", "jun",
    "jul", "ago", "set", "out", "nov", "dez"
  )

  colunas_anuais <- c("codigo", meses)
  colunas_cadastro <- c("codigo", "nome", "plano", "area_m2")

  if (!is.list(dados) || length(dados) != 3L) {
    rlang::abort(
      "Informe os dados dos tres anos.",
      class = "dados_invalidos"
    )
  }

  for (tabela in dados) {
    .validar_colunas(tabela, colunas_anuais)

    if (!"ano" %in% names(tabela)) {
      rlang::abort(
        "A tabela anual precisa informar o ano.",
        class = "tabela_invalida"
      )
    }
  }

  .validar_colunas(cadastro, colunas_cadastro)

  if (anyDuplicated(cadastro$codigo)) {
    rlang::abort(
      "O cadastro possui codigos duplicados.",
      class = "cadastro_duplicado"
    )
  }

  if (anyNA(cadastro$area_m2) ||
      any(!is.finite(cadastro$area_m2)) ||
      any(cadastro$area_m2 <= 0)) {
    rlang::abort(
      "As areas do cadastro devem ser positivas e validas.",
      class = "dados_invalidos"
    )
  }

  longo <- dplyr::bind_rows(dados) |>
    tidyr::pivot_longer(
      cols = dplyr::all_of(meses),
      names_to = "mes",
      values_to = "acessos"
    ) |>
    dplyr::mutate(
      mes = factor(mes, levels = meses, ordered = TRUE)
    )

  resultado <- dplyr::left_join(
    longo,
    cadastro,
    by = "codigo",
    relationship = "many-to-one"
  )


  resultado |>
    dplyr::mutate(
      medida_relativa = acessos / area_m2
    ) |>
    dplyr::select(
      codigo, nome, plano, area_m2,
      ano, mes, acessos, medida_relativa
    ) |>
    dplyr::arrange(codigo, ano, mes)
}

.validar_colunas <- function(tabela, colunas) {

  if (!is.data.frame(tabela) ||
      !all(colunas %in% names(tabela))) {
    rlang::abort(
      "A tabela nao possui todas as colunas esperadas.",
      class = "tabela_invalida"
    )
  }

  invisible(TRUE)
}

#' Imprime uma tabela de acessos das academias
#'
#' Apresenta um resumo com o numero de unidades, anos
#' e meses sem registro antes de imprimir a tabela.
#'
#' @param x Objeto da classe academias.
#' @param ... Argumentos adicionais passados ao metodo de impressao.
#' @export
print.academias <- function(x, ...) {

  unidades <- dplyr::n_distinct(x$codigo)

  anos <- sort(unique(x$ano))

  meses_sem_registro <- sum(is.na(x$acessos))

  cat(
    unidades, "unidades | Anos:",
    paste(anos, collapse = ", "),
    "| Meses sem registro:", meses_sem_registro, "\n"
  )

  NextMethod()
}

#' Resume os dados de acessos das academias
#'
#' Apresenta uma conferencia anual do numero de linhas,
#' meses sem registro e soma dos acessos registrados.
#'
#' @param object Objeto da classe academias.
#' @param ... Argumentos adicionais.
#' @export
summary.academias <- function(object, ...) {

  resumo <- object |>
    dplyr::group_by(ano) |>
    dplyr::summarise(
      linhas = dplyr::n(),
      meses_sem_registro = sum(is.na(acessos)),
      soma_acessos = sum(acessos, na.rm = TRUE),
      .groups = "drop"
    )

  print(resumo)

  invisible(resumo)
}
