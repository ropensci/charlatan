test_that("CreditCardProvider works", {
  aa <- CreditCardProvider$new()

  expect_s3_class(aa, "CreditCardProvider")
  expect_s3_class(aa, "R6")

  expect_type(aa$credit_card_number, "closure")
  expect_type(aa$credit_card_number(), "character")
  expect_type(as.numeric(aa$credit_card_number()), "double")

  expect_type(aa$credit_card_provider, "closure")
  expect_type(aa$credit_card_provider(), "character")

  expect_type(aa$credit_card_security_code, "closure")
  expect_type(aa$credit_card_security_code(), "character")
  expect_type(as.numeric(aa$credit_card_security_code()), "double")
})

test_that("ColorProvider locale support works", {
  bb <- CreditCardProvider$new()$credit_card_type()

  expect_type(bb$length, "double")
  expect_type(bb$name, "character")
  expect_type(bb$prefixes, "character")
  expect_type(bb$security_code, "character")
  expect_type(bb$security_code_length, "double")
})


test_that("ch_credit_card_provider", {
  expect_type(ch_credit_card_provider(), "character")
  expect_equal(length(ch_credit_card_provider(3)), 3)
})


test_that("ch_credit_card_number", {
  expect_type(ch_credit_card_number(), "character")
  expect_type(as.numeric(ch_credit_card_number()), "double")
  expect_equal(length(ch_credit_card_number(10)), 10)
})


test_that("ch_credit_card_security_code", {
  expect_type(ch_credit_card_security_code(), "character")
  expect_type(as.numeric(ch_credit_card_security_code()), "double")
  expect_equal(length(ch_credit_card_security_code(30)), 30)
})


luhn_valid <- function(x) {
  digits <- rev(as.integer(strsplit(x, "")[[1]]))
  even <- seq_along(digits) %% 2 == 0
  digits[even] <- digits[even] * 2
  digits[digits > 9] <- digits[digits > 9] - 9
  sum(digits) %% 10 == 0
}

test_that("credit card numbers have the right length and pass the Luhn check", {
  aa <- CreditCardProvider$new()
  for (card_type in names(credit_card_types)) {
    card <- credit_card_types[[card_type]]
    numbers <- replicate(50, aa$credit_card_number(card_type))
    expect_true(all(nchar(numbers) == card$length), info = card_type)
    expect_true(all(vapply(numbers, luhn_valid, logical(1))), info = card_type)
    expect_true(
      all(vapply(numbers, function(z) any(startsWith(z, card$prefixes)), logical(1))),
      info = card_type
    )
  }
})

test_that("generate_number makes a valid number of the requested length", {
  aa <- CreditCardProvider$new()
  expect_equal(nchar(aa$generate_number("4", 16)), 16)
  expect_true(luhn_valid(aa$generate_number("6011", 16)))
  expect_true(startsWith(aa$generate_number("6011", 16), "6011"))
})

test_that("credit_card_expire gives a future month/year", {
  aa <- CreditCardProvider$new()
  x <- aa$credit_card_expire()
  expect_type(x, "character")
  expect_match(x, "^(0[1-9]|1[0-2])/[0-9]{2}$")
  d <- as.Date(paste0("01/", x), "%d/%m/%y")
  expect_gte(d, as.Date(format(Sys.Date(), "%Y-%m-01")))
  expect_lte(d, Sys.Date() + 3660)
  expect_match(
    aa$credit_card_expire("2030-01-01", "2030-12-31", "%Y-%m"),
    "^2030-[0-9]{2}$"
  )
})

test_that("credit_card_full gives all parts of a card", {
  aa <- CreditCardProvider$new()
  x <- aa$credit_card_full("amex")
  expect_type(x, "character")
  parts <- strsplit(x, "\n")[[1]]
  expect_length(parts, 4)
  expect_equal(parts[1], "American Express")
  expect_match(parts[2], "^\\S+ \\S+")
  expect_match(parts[3], "^3[47][0-9]{13} (0[1-9]|1[0-2])/[0-9]{2}$")
  expect_match(parts[4], "^CID: [0-9]{4}$")
  # a CreditCard object also works as card_type
  card <- aa$credit_card_type("visa13")
  expect_match(aa$credit_card_full(card), "^VISA 13 digit\n")
})

test_that("ch_credit_card_expire and ch_credit_card_full", {
  expect_match(ch_credit_card_expire(), "^[0-9]{2}/[0-9]{2}$")
  expect_length(ch_credit_card_expire(5), 5)
  expect_type(ch_credit_card_full(), "character")
  expect_length(ch_credit_card_full(3), 3)
})
