#' Walrus operator
#'
#' @param sym The symbol to assign to
#' @param val The value to assign
#' @return The assigned value
#' @examples
#' something <- function(name, value) {
#'   structure(list(value), class = name, calls = sys.calls())
#' }
#' Thing := something(1)
#' class(Thing)
#' attr(Thing, "calls")
#' @export
`:=` <- function(sym, val) {
  sc <- sys.call()
  sc[[1L]] <- quote(`<-`)
  sc[[3L]]$name <- as.character(sc[[2L]])
  Exec(sc, parent.frame())
}
