test_that("InternetProvider works", {
  aa <- InternetProvider_en_US$new()
  expect_s3_class(aa, "InternetProvider")
  expect_s3_class(aa, "R6")
  # some locales lack the company, person or lorem data that
  # InternetProvider uses internally; it then uses en_US data for those
  # parts without a warning (the user did not ask for those providers)
  for (loc in aa$allowed_locales()) {
    expect_no_warning(
      ip <- cr_loc_spec_provider("InternetProvider", loc),
      message = "does not have locale"
    )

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

test_that("emails, user names and domains are valid in every locale", {
  email_regex <- "^[a-z0-9._-]+@[a-z0-9-]+(\\.[a-z0-9-]+)*\\.[a-z]{2,}$"
  for (loc in InternetProvider_en_US$new()$allowed_locales()) {
    ip <- suppressWarnings(cr_loc_spec_provider("InternetProvider", loc))
    emails <- replicate(100, ip$email())
    expect_true(all(grepl(email_regex, emails)), label = loc)
    expect_false(any(grepl("@NA\\.|@na\\.", emails)), label = loc)
    user_names <- replicate(50, ip$user_name())
    expect_true(all(grepl("^[a-z0-9._-]+$", user_names)), label = loc)
    # user names come from the locale's name data, not the fallback
    expect_false(any(grepl("^user[0-9]{4}$", user_names)), label = loc)
    expect_true(all(grepl("^[a-z0-9-]+$", replicate(50, ip$domain_word()))), label = loc)
  }
})

test_that("locale replacements are applied in to_ascii", {
  de <- suppressWarnings(InternetProvider_de_DE$new())
  expect_equal(de$to_ascii("Müller"), "Mueller")
})

test_that("mac_address has six octets", {
  aa <- InternetProvider_en_US$new()
  macs <- replicate(20, aa$mac_address())
  expect_true(all(grepl("^([0-9a-f]{2}:){5}[0-9a-f]{2}$", macs)))
})
