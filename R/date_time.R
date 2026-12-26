#' Create dates and times
#'
#' @name date_time
#' @export
#' @template params
#' @seealso [DateTimeProvider]
#' @examples
#' ch_timezone()
#' ch_timezone(10)
#'
#' ch_unix_time()
#' ch_unix_time(20)
#'
#' ch_date_time()
#' ch_date_time(20)
ch_timezone <- function(n = 1) {
  check_n(n)
  if (n == 1) {
    DateTimeProvider$new()$timezone()
  } else {
    x <- DateTimeProvider$new()
    rep_n(n, x$timezone())
  }
}

#' @export
#' @rdname date_time
ch_unix_time <- function(n = 1) {
  check_n(n)
  if (n == 1) {
    DateTimeProvider$new()$unix_time()
  } else {
    x <- DateTimeProvider$new()
    rep_n(n, x$unix_time())
  }
}

#' @export
#' @rdname date_time
ch_date_time <- function(n = 1) {
  check_n(n)
  x <- DateTimeProvider$new()
  # always a POSIXct vector, whatever n is
  x$date_time_fromtimestamp(rep_n(n, x$unix_time()))
}
