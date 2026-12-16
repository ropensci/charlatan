#' Create fake person names
#'
#' @export
#' @template params
#' @param locale (character) the locale to use. See
#' `PersonProvider$new()$allowed_locales()` for locales supported
#' (default: en_US)
#' @param messy (logical) make some messy data. Default: `FALSE`, or the
#' global setting from [charlatan_settings()] when `messy` is not given
#' @seealso [PersonProvider_en_US]
#' @examples
#' ch_name()
#' ch_name(10)
#' # or even ch_name(500)
#'
#' ch_name(locale = "fr_FR", n = 10)
#' ch_name(locale = "fr_CH", n = 10)
#' ch_name(locale = "fa_IR", n = 10)
#' ch_name(locale = "fi_FI", n = 10)
ch_name <- function(n = 1, locale = NULL, messy = FALSE) {
  check_n(n)
  if (is.null(locale)) {
    locale <- "en_US"
  }
  pp <- locale_provider("PersonProvider", locale)
  if (!is.logical(messy)) {
    stop("Messy should be TRUE, or FALSE", call. = FALSE)
  }
  # an explicit messy argument is checked against the global setting;
  # without one the provider already follows charlatan_settings()
  if (!missing(messy)) pp$change_messy(messy)
  if (n == 1) {
    pp$render()
  } else {
    rep_n(n, pp$render())
  }
}
