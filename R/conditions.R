# Collection of error functions for enum conditions
err <- local({
  enum_error <- function(msg, class = NULL) {
    errorCondition(
      msg,
      class = c(sprintf("enum::%s_error", class), "enum::error"),
      package = "enum"
    )
  }

  unnamed_enum <- function() {
    msg <- "Enum values must be named when provided as a list"
    enum_error(msg, "unnamed")
  }

  duplicated_enum <- function(values) {
    bad <- unique(values[duplicated(values)])
    msg <- sprintf(
      "Enum values must be unique. The following values are duplicated:%s",
      paste0(bad, collapse = ", ")
    )
    enum_error(msg, "duplicated")
  }

  get_enum <- function(value, name) {
    enum_name <- if (is.null(name)) {
      "enum"
    } else {
      sprintf("Enum{%s}", name)
    }

    msg <- sprintf("'%s' is not a valid %s value", value, enum_name)
    enum_error(
      msg,
      if (!is.null(name)) sprintf("Enum{%s}", name) else NULL
    )
  }

  enum_set <- function(value) {}
  environment()
})
