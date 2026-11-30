
test_that("caminho_dado localiza arquivos existentes", {
  caminho <- caminho_dado("cadastro.csv")

  expect_type(caminho, "character")
  expect_length(caminho, 1)
  expect_true(file.exists(caminho))
})

test_that("caminho_dado rejeita argumentos inválidos", {
  expect_error(caminho_dado(""), class = "argumento_invalido")
  expect_error(caminho_dado(NA_character_), class = "argumento_invalido")
  expect_error(caminho_dado(c("a.csv", "b.csv")),
               class = "argumento_invalido")
  expect_error(caminho_dado(123), class = "argumento_invalido")
})

test_that("caminho_dado informa arquivos inexistentes", {
  expect_error(
    caminho_dado("arquivo_inexistente.csv"),
    class = "arquivo_ausente"
  )
})

test_that("ler_acessos importa corretamente os dados anuais", {
  dados <- ler_acessos("acessos_2023.csv")

  expect_s3_class(dados, "tbl_df")
  expect_equal(dim(dados), c(9L, 13L))
  expect_type(dados$codigo, "character")
  expect_true(all(vapply(dados[-1], is.integer, logical(1))))
})

test_that("ler_acessos preserva valores ausentes", {
  dados <- ler_acessos("acessos_2023.csv")

  expect_true(anyNA(as.data.frame(dados)[, -1]))
})

test_that("ler_acessos rejeita argumentos inválidos", {
  expect_error(ler_acessos(""), class = "argumento_invalido")
  expect_error(ler_acessos(NA_character_),
               class = "argumento_invalido")
  expect_error(ler_acessos(123), class = "argumento_invalido")
})

test_that("ler_cadastro importa corretamente os dados cadastrais", {
  dados <- ler_cadastro()

  expect_s3_class(dados, "tbl_df")
  expect_equal(dim(dados), c(10L, 4L))
  expect_type(dados$codigo, "character")
  expect_type(dados$nome, "character")
  expect_type(dados$plano, "character")
  expect_type(dados$area_m2, "double")
})
