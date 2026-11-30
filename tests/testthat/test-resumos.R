
test_that("resumo por unidade apresenta os resultados esperados", {
  resultado <- resumir_por_unidade(acessos)

  expect_equal(nrow(resultado), 9)
  expect_equal(sum(resultado$total_acessos), 2795358)
  expect_equal(sum(resultado$meses_sem_registro), 12)
})

test_that("resumo por categoria apresenta as duas categorias", {
  resultado <- resumir_por_categoria(acessos)

  expect_equal(nrow(resultado), 2)
  expect_setequal(resultado$plano, c("Popular", "Premium"))
  expect_equal(sum(resultado$total_acessos), 2795358)
  expect_equal(sum(resultado$meses_sem_registro), 12)
})

test_that("resumo por ano apresenta os três anos", {
  resultado <- resumir_por_ano(acessos)

  expect_equal(nrow(resultado), 3)
  expect_equal(resultado$ano, c(2023, 2024, 2025))
  expect_equal(
    resultado$total_acessos,
    c(949730, 937759, 907869)
  )
  expect_equal(
    resultado$meses_sem_registro,
    c(5, 4, 3)
  )
})

test_that("resumo por mês mantém a ordem cronológica", {
  resultado <- resumir_por_mes(acessos)

  expect_equal(nrow(resultado), 12)

  expect_identical(
    as.character(resultado$mes),
    c(
      "jan", "fev", "mar", "abr", "mai", "jun",
      "jul", "ago", "set", "out", "nov", "dez"
    )
  )

  expect_equal(sum(resultado$meses_sem_registro), 12)
})

test_that("resumos tratam grupos sem valores disponíveis", {
  expect_identical(
    academias:::.media_valores(c(NA_real_, NA_real_)),
    NA_real_
  )

  expect_equal(
    academias:::.media_valores(c(10, 20, NA_real_)),
    15
  )
})

