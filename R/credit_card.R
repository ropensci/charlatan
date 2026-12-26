#' Create fake credit card data
#'
#' @export
#' @name ch_credit
#' @template params
#' @seealso [CreditCardProvider]
#' @examples
#' ch_credit_card_provider()
#' ch_credit_card_provider(n = 4)
#'
#' ch_credit_card_number()
#' ch_credit_card_number(n = 10)
#' # or even ch_credit_card_number(n = 500)
#'
#' ch_credit_card_security_code()
#' ch_credit_card_security_code(n = 10)
#' # or even ch_credit_card_security_code(n = 500)
#'
#' ch_credit_card_expire()
#' ch_credit_card_expire(n = 5)
#'
#' cat(ch_credit_card_full())
#' ch_credit_card_full(n = 3)
ch_credit_card_provider <- function(n = 1) {
  check_n(n)
  if (n == 1) {
    CreditCardProvider$new()$credit_card_provider()
  } else {
    x <- CreditCardProvider$new()
    rep_n(n, x$credit_card_provider())
  }
}

#' @export
#' @rdname ch_credit
ch_credit_card_number <- function(n = 1) {
  check_n(n)
  if (n == 1) {
    CreditCardProvider$new()$credit_card_number()
  } else {
    x <- CreditCardProvider$new()
    rep_n(n, x$credit_card_number())
  }
}

#' @export
#' @rdname ch_credit
ch_credit_card_security_code <- function(n = 1) {
  check_n(n)
  if (n == 1) {
    CreditCardProvider$new()$credit_card_security_code()
  } else {
    x <- CreditCardProvider$new()
    rep_n(n, x$credit_card_security_code())
  }
}

#' @export
#' @rdname ch_credit
ch_credit_card_expire <- function(n = 1) {
  check_n(n)
  x <- CreditCardProvider$new()
  rep_n(n, x$credit_card_expire())
}

#' @export
#' @rdname ch_credit
ch_credit_card_full <- function(n = 1) {
  check_n(n)
  x <- CreditCardProvider$new()
  rep_n(n, x$credit_card_full())
}
