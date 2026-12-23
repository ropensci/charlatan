test_that("InternetProvider works", {
  aa <- InternetProvider_en_US$new()
  expect_s3_class(aa, "InternetProvider")
  expect_s3_class(aa, "R6")
  # we don't have providers for every locale, so some
  # providers that are called from InternetProvider will
  # default to en_US and warn us. That is good and useful but
  # we must capture and check those warnings.
  # But I don't want to hard-code all the locales that are missing for every
  # combination of locales. So here is a workaround to check all methods for
  # all locales but also capture all warnings.

  cp <- locale_mismatch("InternetProvider", "CompanyProvider")
  lp <- locale_mismatch("InternetProvider", "LoremProvider")
  pp <- locale_mismatch("InternetProvider", "PersonProvider")
  warn_locales <- unique(c(cp, lp, pp))
  local_edition(2) ## some of these providers have multiple subproviders and
  # therefore multiple warnings, but version 3 of testthat only captures the
  # first warning

  for (loc in aa$allowed_locales()) {
    # bit of a workaround to make sure we capture warnings for a subset only.
    if (loc %in% warn_locales) {
      expect_warning(
        {
          ip <- cr_loc_spec_provider("InternetProvider", loc)
        },
        regexp = sprintf("Provider does not have locale %s, defaulting to", loc),
        label = loc
      )
    } else {
      ip <- cr_loc_spec_provider("InternetProvider", loc)
    }

    expect_type(ip$tld, "closure")
    expect_type(ip$tld(), "character")

    expect_type(ip$ascii_email, "closure")
    expect_match(ip$ascii_email(), "\\@")

    expect_type(ip$domain_name, "closure")
    expect_type(ip$domain_name(), "character")

    expect_type(ip$email, "closure")
    expect_type(ip$email(), "character")
    expect_match(ip$email(), "\\@")

    expect_type(ip$image_url(), "character")
    expect_match(ip$image_url(), "http")

    expect_type(ip$slug(), "character")
    expect_match(ip$slug(), "-")
    expect_match(ip$slug(), "[A-Za-z]")
  }
})

test_that("IP address generation works", {
  skip_if_not_installed("ipaddress")

  aa <- InternetProvider_en_US$new()

  expect_type(aa$ipv4(), "character")
  expect_true(ipaddress::is_ipv4(ipaddress::ip_address(aa$ipv4())))

  expect_type(aa$ipv4(network = TRUE), "character")
  expect_true(ipaddress::is_ipv4(ipaddress::ip_network(aa$ipv4(network = TRUE))))

  expect_type(aa$ipv6(), "character")
  expect_true(ipaddress::is_ipv6(ipaddress::ip_address(aa$ipv6())))

  expect_type(aa$ipv6(network = TRUE), "character")
  expect_true(ipaddress::is_ipv6(ipaddress::ip_network(aa$ipv6(network = TRUE))))
})

run_realistic_data_vignette <- function() {
  skip_if_not_installed("knitr")
  vignette_path <- test_path("..", "..", "vignettes", "creating-realistic-data.Rmd")
  skip_if_not(file.exists(vignette_path))

  tmp_r <- tempfile(fileext = ".R")
  on.exit(unlink(tmp_r), add = TRUE)
  knitr::purl(vignette_path, output = tmp_r, quiet = TRUE)

  env <- new.env(parent = globalenv())
  source(tmp_r, local = env)
  env
}

test_that("creating-realistic-data vignette builds without ipaddress", {
  orig_require_namespace <- base::requireNamespace
  local_mocked_bindings(
    requireNamespace = function(package, ...) {
      if (identical(package, "ipaddress")) {
        return(FALSE)
      }
      orig_require_namespace(package, ...)
    },
    .package = "base"
  )

  expect_no_error(env <- run_realistic_data_vignette())
  expect_true(exists("prot_health", envir = env))
  expect_false("ip_address" %in% names(env$prot_health))
})

test_that("creating-realistic-data vignette includes ip_address when ipaddress is installed", {
  skip_if_not_installed("ipaddress")

  expect_no_error(env <- run_realistic_data_vignette())
  expect_true("ip_address" %in% names(env$prot_health))
  expect_true(ipaddress::is_ipv4(ipaddress::ip_address(env$prot_health$ip_address)))
})
