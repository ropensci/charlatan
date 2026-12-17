
test_that("randomize_nb_elements keeps values within min and max", {
  aa <- BaseProvider$new()
  x <- replicate(200, aa$randomize_nb_elements(10, min = 5, max = 100))
  expect_true(all(x >= 6 & x <= 14))
  y <- replicate(200, aa$randomize_nb_elements(10, min = 1, max = 8))
  expect_true(all(y >= 6 & y <= 8))
})
