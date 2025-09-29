test_that("maternal_function outputs correct structure", {
  path <- system.file("extdata", "maternal_mortality.csv", package = "yourpackagename")
  df <- maternal_function(path)
  expect_s3_class(df, "data.frame")
  expect_true(all(c("iso", "year", "maternal_mortality") %in% names(df)))

  expect_gt(nrow(df), 100)
  expect_equal(length(unique(df$year)), 20)

  expect_type(df$year, "double")

  expect_equal(nrow(df), nrow(unique(df[, c("iso", "year")])))
})

