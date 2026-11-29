test_that("enum() works", {
  # nolint next: object_name_linter.
  Letters <- enum(letters)
  expect_identical(Letters(), Letters$list())
  expect_identical(Letters(Letters), letters)
  expect_no_error(Letters(sample(letters, 10)))

  # nolint next: object_name_linter.
  Codes := Enum(
    None = NA,
    Success = 0L,
    Warning = 1L,
    Error = 2L
  )
  expect_identical(Codes("Success"), 0L)
  expect_identical(Codes@Warning, 1L)
  expect_identical(Codes$type, "integer")
})

test_that("matching works as expected", {
  e <- enum(1:3)
  foo <- function(x = e) e(x)
  expect_identical(foo(), 1:3)
  expect_identical(foo(2), 2L)
  expect_identical(foo(3:1), 3:1)
  expect_error(foo("a"), class = "enum::error")

  foo <- function(x = e) {
    if (missing(x)) {
      x <- e()[[1L]]
    } else {
      x <- e(x)
      if (length(x) > 1) {
        warning("correct warning")
      }
    }
    x[1L]
  }

  expect_no_warning(
    expect_identical(foo(), 1L)
  )

  expect_no_warning(
    expect_identical(foo(2), 2L)
  )

  expect_no_warning(
    expect_identical(foo(), foo(1))
  )

  expect_warning(
    expect_identical(foo(1:3), 1L),
    "correct warning"
  )
})

test_that("match_enum()", {
  foo <- function(x = enum(1:3)) match_enum(x)
  expect_identical(foo(), 1:3)
  expect_identical(foo(1), 1L)
})

test_that("match_enum() errors", {
  foo <- function(x = enum(1:3)) match_enum(x)
  expect_error(foo(0), class = "enum::error")
  bar <- function(x = 1:3) match_enum(x)
  expect_error(bar(0), class = "enum::enum_class")
})

test_that("enum() errors", {
  expect_error(
    enum(list(1), 2),
    class = "enum::unnamed_error",
  )

  expect_error(
    enum(1, 2, 2),
    class = "enum::duplicated_error",
  )

  expect_no_error(
    enum(a = 1, b = 1),
  )

  expect_error(
    enum(a = 1, a = 2),
    class = "enum::duplicated_error",
  )

  expect_error(
    enum(letters)("!"),
    class = "enum::error"
  )

  expect_error(
    Enum("Shapes", "Circle")("Square"),
    class = "enum::Enum{Shapes}_error",
  )
})

test_that("snapshots", {
  expect_snapshot(enum(1:20))
  expect_snapshot(enum(letters))
  expect_snapshot(print(enum(letters), n = NA))
  expect_snapshot(print(enum(letters), n = 15))

  expect_snapshot(
    Enum(
      "Shapes",
      triangle = 3,
      square = 4,
      pentagon = 5,
      hexagon = 6
    )
  )

  expect_snapshot(format(enum(letters)))
  expect_snapshot(format(Enum("States", `names<-`(state.name, state.abb))))
})
