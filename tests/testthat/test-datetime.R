test_that("DateTimeProvider works", {
  aa <- DateTimeProvider$new()

  expect_s3_class(aa, "DateTimeProvider")
  expect_s3_class(aa, "R6")

  expect_type(aa$unix_time, "closure")
  expect_type(aa$unix_time(), "double")

  expect_type(aa$date, "closure")
  expect_type(aa$date("%Y"), "character")
  expect_equal(nchar(aa$date("%Y")), 4)

  expect_type(aa$date_time, "closure")
  expect_s3_class(aa$date_time(), "POSIXct")
  expect_type(aa$date_time(), "double")

  expect_type(aa$year, "closure")
  expect_type(aa$year(), "character")
  expect_equal(nchar(aa$year()), 4)

  expect_type(aa$century, "closure")
  expect_type(aa$century(), "character")

  expect_type(aa$timezone, "closure")
  expect_type(aa$timezone(), "character")
  expect_length(aa$timezone(), 1)
})


test_that("ch_timezone", {
  aa <- ch_timezone()

  expect_type(aa, "character")
  expect_length(aa, 1)
  all_timezones <- unlist(lapply(dt_countries, `[[`, 1))
  zones <- ch_timezone(50)
  expect_type(zones, "character")
  expect_true(all(zones %in% all_timezones))
})

test_that("ch_timezone - n parameter", {
  expect_equal(length(ch_timezone(n = 10)), 10)
  expect_equal(length(ch_timezone(n = 100)), 100)
  expect_equal(length(ch_timezone(n = 500)), 500)
})


test_that("ch_unix_time", {
  aa <- ch_unix_time()

  expect_type(aa, "double")
  expect_gt(nchar(aa), 1)
})

test_that("ch_unix_time - n parameter", {
  expect_equal(length(ch_unix_time(n = 10)), 10)
  expect_equal(length(ch_unix_time(n = 100)), 100)
  expect_equal(length(ch_unix_time(n = 500)), 500)
})


test_that("ch_date_time", {
  aa <- ch_date_time()

  # class posixct
  expect_s3_class(aa, "POSIXct")
  # its type double
  expect_type(aa, "double")
})

test_that("ch_date_time - n parameter", {
  expect_equal(length(ch_date_time(n = 10)), 10)
  expect_equal(length(ch_date_time(n = 100)), 100)
  expect_equal(length(ch_date_time(n = 500)), 500)
})

test_that("ch_date_time returns POSIXct for any n", {
  for (n in c(0, 1, 2, 10)) {
    out <- ch_date_time(n = n)
    expect_s3_class(out, "POSIXct")
    expect_length(out, n)
  }
  expect_identical(class(fraudster()$date_time(3)), class(ch_date_time(3)))
})

test_that("time zones do not use old or merged IANA names", {
  # these names are only links in the time zone database, and some systems
  # (for example Debian and Ubuntu without tzdata-legacy) do not have them
  old <- c(
    "Africa/Asmera", "Asia/Calcutta", "Pacific/Enderbury", "Asia/Rangoon",
    "Asia/Katmandu", "Europe/Kiev", "Europe/Uzhgorod", "Europe/Zaporozhye",
    "Asia/Saigon", "Pacific/Truk", "Pacific/Ponape", "America/Montreal",
    "America/Nipigon", "America/Thunder_Bay", "America/Pangnirtung",
    "America/Rainy_River", "America/Yellowknife", "America/Shiprock",
    "Asia/Harbin", "Asia/Chongqing", "Asia/Kashgar", "Australia/Currie",
    "Asia/Choibalsan"
  )
  tz <- unlist(lapply(dt_countries, `[[`, 1))
  expect_equal(intersect(tz, old), character(0))
})
