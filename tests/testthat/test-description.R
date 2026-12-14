r_version_needed <- function(pkg) {
  depends <- utils::packageDescription(pkg)$Depends
  if (is.null(depends)) {
    return(numeric_version("0.0"))
  }
  m <- regmatches(depends, regexpr("R \\(>= *[0-9.]+\\)", depends))
  if (length(m) == 0) {
    return(numeric_version("0.0"))
  }
  numeric_version(gsub("[^0-9.]", "", m))
}

test_that("minimum R version is at least what tibble needs", {
  skip_on_cran() # a newer tibble may need a newer R; that is a release-time check
  skip_if_not_installed("tibble")
  expect_true(r_version_needed("charlatan") >= numeric_version("3.4.0"))
  expect_true(r_version_needed("charlatan") >= r_version_needed("tibble"))
})
