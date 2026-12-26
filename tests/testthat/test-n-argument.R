ch_funs <- c(
  "ch_color_name", "ch_safe_color_name", "ch_hex_color", "ch_safe_hex_color",
  "ch_rgb_color", "ch_rgb_css_color", "ch_company", "ch_lat", "ch_lon",
  "ch_position", "ch_credit_card_provider", "ch_credit_card_number",
  "ch_credit_card_security_code", "ch_credit_card_expire",
  "ch_credit_card_full", "ch_currency", "ch_timezone",
  "ch_unix_time", "ch_date_time", "ch_doi", "ch_element_symbol",
  "ch_element_element", "ch_job", "ch_name", "ch_double", "ch_integer",
  "ch_unif", "ch_norm", "ch_lnorm", "ch_phone_number", "ch_gene_sequence",
  "ch_ssn", "ch_taxonomic_genus", "ch_taxonomic_epithet",
  "ch_taxonomic_species"
)

call_ch <- function(fun, n) {
  args <- list(n = n)
  if (fun == "ch_beta") args <- c(args, shape1 = 1, shape2 = 1)
  do.call(fun, args)
}

test_that("ch_* functions give a clear error for an invalid n", {
  for (fun in c(ch_funs, "ch_beta")) {
    for (bad in list(NA, -1, c(1, 2), 2.5, "a")) {
      expect_error(call_ch(fun, bad), "n must be a single", label = fun)
    }
  }
})

test_that("ch_* functions return an empty result of the same type for n = 0", {
  for (fun in c(ch_funs, "ch_beta")) {
    one <- call_ch(fun, 3)
    none <- call_ch(fun, 0)
    expect_length(none, 0)
    expect_identical(typeof(none), typeof(one), label = fun)
  }
})

test_that("fraudster methods check n and handle n = 0", {
  f <- fraudster()
  expect_error(f$name(n = NA), "n must be a single")
  expect_error(f$job(n = -1), "n must be a single")
  expect_length(f$name(n = 0), 0)
  expect_type(f$name(n = 0), "character")
  expect_type(f$credit_card_number(n = 0), "character")
})

test_that("ch_generate works with n = 0", {
  out <- ch_generate(n = 0)
  expect_equal(nrow(out), 0)
  expect_type(out$name, "character")
})
