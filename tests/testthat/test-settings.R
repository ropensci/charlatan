test_that("charlatan_settings - default", {
  aa <- charlatan_settings()

  expect_type(aa, "list")
  expect_named(aa, "global_messy")
  expect_null(aa$global_messy)
})

test_that("charlatan_settings - set messy to TRUE", {
  aa <- charlatan_settings(messy = TRUE)

  expect_type(aa, "list")
  expect_named(aa, "global_messy")
  expect_true(aa$global_messy)
})

test_that("charlatan_settings - global settings override local settings", {
  # reset settings
  charlatan_settings()

  aa <- PersonProvider_en_US$new()
  expect_false(aa$messy)

  charlatan_settings(messy = TRUE)
  expect_warning(PersonProvider_en_US$new(messy = FALSE))
  bb <- suppressWarnings(PersonProvider_en_US$new(messy = FALSE))
  expect_true(bb$messy)
})

test_that("global messy setting applies without repeated warnings", {
  on.exit(charlatan_settings())
  charlatan_settings(messy = TRUE)
  # nothing asked locally: follow the global setting silently
  expect_no_warning(x <- ch_name(3))
  expect_no_warning(pp <- PersonProvider_en_US$new())
  expect_true(pp$messy)
  # an explicit, conflicting local value still warns, once
  expect_warning(ch_name(messy = FALSE), "Global setting for messy is TRUE")
  expect_length(
    testthat::capture_warnings(ch_name(messy = FALSE)),
    1
  )
})

test_that("providers used internally fall back to en_US without a warning", {
  expect_no_warning(InternetProvider_fr_FR$new())
})
