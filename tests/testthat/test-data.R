
test_that("conjunto de dados acessos está documentado e disponível", {
  data("acessos", package = "academias")

  expect_s3_class(acessos, "academias")
  expect_s3_class(acessos, "tbl_df")
  expect_equal(nrow(acessos), 324)
  expect_equal(ncol(acessos), 8)

  expect_equal(
    sum(is.na(acessos$acessos)),
    12
  )

  expect_equal(
    sum(acessos$acessos, na.rm = TRUE),
    2795358
  )

  expect_true("acessos" %in% data(package = "academias")$results[, "Item"])
})

