#' Create fake taxonomic names
#'
#' @export
#' @name taxonomy
#' @template params
#' @inheritSection TaxonomyProvider Names
#' @inheritSection TaxonomyProvider Taxonomic authority
#' @param locale Locale for provider
#' @seealso [TaxonomyProvider]
#' @examples
#' ch_taxonomic_genus()
#' ch_taxonomic_genus(10)
#' # or even ch_taxonomic_genus(500)
#'
#' ch_taxonomic_epithet()
#' ch_taxonomic_epithet(10)
#' # or even ch_taxonomic_epithet(500)
#'
#' ch_taxonomic_species()
#' ch_taxonomic_species(10)
#' # or even ch_taxonomic_species(500)
ch_taxonomic_genus <- function(n = 1, locale = "en_US") {
  check_n(n)
  x <- subclass(provider = "TaxonomyProvider", locale = locale)
  if (n == 1) {
    x$genus()
  } else {
    rep_n(n, x$genus())
  }
}

#' @export
#' @rdname taxonomy
ch_taxonomic_epithet <- function(n = 1, locale = "en_US") {
  check_n(n)
  x <- subclass(provider = "TaxonomyProvider", locale = locale)
  if (n == 1) {
    x$epithet()
  } else {
    rep_n(n, x$epithet())
  }
}

#' @export
#' @rdname taxonomy
ch_taxonomic_species <- function(n = 1, locale = "en_US") {
  check_n(n)
  x <- subclass(provider = "TaxonomyProvider", locale = locale)
  if (n == 1) {
    x$species()
  } else {
    rep_n(n, x$species())
  }
}
