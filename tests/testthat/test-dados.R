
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

test_that("arrumar_acessos produz a tabela esperada", {
  dados <- arrumar_acessos()

  expect_s3_class(dados, "tbl_df")
  expect_equal(dim(dados), c(324L, 8L))
  expect_equal(dplyr::n_distinct(dados$codigo), 9L)
  expect_true(is.ordered(dados$mes))

  expect_identical(
    levels(dados$mes),
    c("jan", "fev", "mar", "abr", "mai", "jun",
      "jul", "ago", "set", "out", "nov", "dez")
  )
})

test_that("arrumar_acessos preserva os meses sem registro", {
  dados <- arrumar_acessos()

  expect_equal(sum(is.na(dados$acessos)), 12L)
  expect_equal(sum(is.na(dados$medida_relativa)), 12L)
})

test_that("arrumar_acessos confere os totais anuais", {
  dados <- arrumar_acessos()

  resumo <- dados |>
    dplyr::group_by(ano) |>
    dplyr::summarise(
      ausentes = sum(is.na(acessos)),
      total = sum(acessos, na.rm = TRUE),
      .groups = "drop"
    )

  expect_equal(resumo$ausentes, c(5L, 4L, 3L))
  expect_equal(resumo$total, c(949730, 937759, 907869))
})

test_that("arrumar_acessos calcula a medida relativa corretamente", {
  dados <- arrumar_acessos()

  validos <- !is.na(dados$acessos)

  expect_equal(
    dados$medida_relativa[validos],
    dados$acessos[validos] / dados$area_m2[validos]
  )
})

test_that("arrumar_acessos mantém os dados cadastrais", {
  dados <- arrumar_acessos()

  expect_false(anyNA(dados$nome))
  expect_false(anyNA(dados$plano))
  expect_false(anyNA(dados$area_m2))
})

test_that("validar_colunas aceita tabelas com colunas esperadas", {
  tabela <- data.frame(
    codigo = "AC01",
    nome = "Academia Teste"
  )

  expect_no_error(
    academias:::.validar_colunas(
      tabela,
      c("codigo", "nome")
    )
  )
})

test_that("validar_colunas identifica colunas ausentes", {
  tabela <- data.frame(
    codigo = "AC01",
    nome = "Academia Teste"
  )

  expect_error(
    academias:::.validar_colunas(
      tabela,
      c("codigo", "nome", "area_m2")
    ),
    class = "tabela_invalida"
  )
})

test_that("validar_colunas rejeita objetos que nao sao tabelas", {
  expect_error(
    academias:::.validar_colunas(
      "nao e uma tabela",
      "codigo"
    ),
    class = "tabela_invalida"
  )
})


test_that("arrumar_tabelas rejeita quantidade incorreta de anos", {
  expect_error(
    academias:::.arrumar_tabelas(
      list(),
      ler_cadastro()
    ),
    class = "dados_invalidos"
  )
})

test_that("arrumar_tabelas rejeita colunas ausentes nos dados anuais", {
  dados <- lapply(2023:2025, function(ano) {
    tabela <- ler_acessos(
      paste0("acessos_", ano, ".csv")
    )
    dplyr::mutate(tabela, ano = ano)
  })

  dados[[1]] <- dplyr::select(dados[[1]], -jan)

  expect_error(
    academias:::.arrumar_tabelas(dados, ler_cadastro()),
    class = "tabela_invalida"
  )
})

test_that("arrumar_tabelas exige a coluna ano", {
  dados <- lapply(2023:2025, function(ano) {
    tabela <- ler_acessos(
      paste0("acessos_", ano, ".csv")
    )
    dplyr::mutate(tabela, ano = ano)
  })

  dados[[1]] <- dplyr::select(dados[[1]], -ano)

  expect_error(
    academias:::.arrumar_tabelas(dados, ler_cadastro()),
    class = "tabela_invalida"
  )
})

test_that("arrumar_tabelas rejeita colunas ausentes no cadastro", {
  dados <- lapply(2023:2025, function(ano) {
    tabela <- ler_acessos(
      paste0("acessos_", ano, ".csv")
    )
    dplyr::mutate(tabela, ano = ano)
  })

  cadastro <- dplyr::select(ler_cadastro(), -area_m2)

  expect_error(
    academias:::.arrumar_tabelas(dados, cadastro),
    class = "tabela_invalida"
  )
})

test_that("arrumar_tabelas rejeita codigos duplicados", {
  dados <- lapply(2023:2025, function(ano) {
    tabela <- ler_acessos(
      paste0("acessos_", ano, ".csv")
    )
    dplyr::mutate(tabela, ano = ano)
  })

  cadastro <- ler_cadastro()
  cadastro <- dplyr::bind_rows(cadastro, cadastro[1, ])

  expect_error(
    academias:::.arrumar_tabelas(dados, cadastro),
    class = "cadastro_duplicado"
  )
})

test_that("arrumar_tabelas rejeita areas invalidas", {
  dados <- lapply(2023:2025, function(ano) {
    tabela <- ler_acessos(
      paste0("acessos_", ano, ".csv")
    )
    dplyr::mutate(tabela, ano = ano)
  })

  cadastro <- ler_cadastro()
  cadastro$area_m2[1] <- 0

  expect_error(
    academias:::.arrumar_tabelas(dados, cadastro),
    class = "dados_invalidos"
  )
})


test_that("resumos por unidade, categoria, ano e mês funcionam", {
  dados <- arrumar_acessos()

  unidade <- resumir_por_unidade(dados)
  categoria <- resumir_por_categoria(dados)
  ano <- resumir_por_ano(dados)
  mes <- resumir_por_mes(dados)

  expect_equal(nrow(unidade), 9)
  expect_equal(nrow(categoria), 2)
  expect_equal(nrow(ano), 3)
  expect_equal(nrow(mes), 12)

  expect_equal(sum(unidade$total_acessos), 2795358)
  expect_equal(sum(categoria$total_acessos), 2795358)
  expect_equal(sum(ano$total_acessos), 2795358)

  expect_equal(sum(unidade$meses_sem_registro), 12)
  expect_equal(sum(categoria$meses_sem_registro), 12)
  expect_equal(sum(ano$meses_sem_registro), 12)
  expect_equal(sum(mes$meses_sem_registro), 12)

  expect_identical(
    as.character(mes$mes),
    c("jan", "fev", "mar", "abr", "mai", "jun",
      "jul", "ago", "set", "out", "nov", "dez")
  )
})

test_that("métodos S3 da classe academias funcionam", {
  dados <- arrumar_acessos()

  expect_s3_class(dados, "academias")
  expect_output(print(dados), "9 unidades")
  expect_s3_class(summary(dados), "tbl_df")
})


test_that("métodos S3 estão registrados", {
  expect_false(
    is.null(getS3method("print", "academias", optional = TRUE))
  )

  expect_false(
    is.null(getS3method("summary", "academias", optional = TRUE))
  )
})

test_that("media_valores trata grupos sem valores disponíveis", {
  expect_identical(
    academias:::.media_valores(c(NA_real_, NA_real_)),
    NA_real_
  )

  expect_equal(
    academias:::.media_valores(c(10, 20, NA_real_)),
    15
  )
})
