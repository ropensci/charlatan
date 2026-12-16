test_that("PhoneNumberProvider works", {
  aa <- PhoneNumberProvider_en_US$new()

  expect_s3_class(aa, "PhoneNumberProvider")
  expect_s3_class(aa, "R6")

  expect_type(aa$render, "closure")
  expect_type(aa$render(), "character")

  expect_type(PhoneNumberProvider_fr_FR$new()$render(), "character")
  expect_type(PhoneNumberProvider_sk_SK$new()$render(), "character")
  expect_type(PhoneNumberProvider_en_AU$new()$render(), "character")
  expect_type(PhoneNumberProvider_es_PE$new()$render(), "character")
})

test_that("no_NO is an allowed PhoneNumberProvider locale", {
  expect_true("no_NO" %in% PhoneNumberProvider_en_US$new()$allowed_locales())
  expect_type(ch_phone_number(locale = "no_NO"), "character")
})
