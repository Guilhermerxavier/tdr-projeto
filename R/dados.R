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
