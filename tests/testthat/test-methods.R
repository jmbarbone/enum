test_that("levels(enum)", {
  berry <- c("Blueberry", "Raspberry", "Banana")
  Berry <- enum(berry) # nolint: object_name_linter.
  expect_identical(levels(Berry), berry)
})
