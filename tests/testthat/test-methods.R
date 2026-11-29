test_that("levels(enum)", {
  berry <- c("Blueberry", "Raspberry", "Banana")
  Berry <- enum(berry)
  expect_identical(levels(Berry), berry)
})
