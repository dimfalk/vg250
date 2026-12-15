test_that("Output type is as expected.", {

  expect_type(is_present("Aachen"), "logical")
})

test_that("Function working as intended.", {

  expect_equal(is_present("Aachen"), TRUE)

  expect_equal(is_present("Bonn"), TRUE)

  expect_equal(is_present("Freiburg im Breisgau"), TRUE)

  expect_equal(is_present("Aix La Chapelle"), FALSE)
})

test_that("Fallbacks working as intended.", {

  expect_equal(is_present("Roth") |> suppressWarnings(), TRUE)

  expect_equal(is_present("Freiburg") |> suppressWarnings(), FALSE)

  expect_warning(is_present("Roth"))

  expect_warning(is_present("Freiburg"))
})

test_that("Invalid input for argument 'x' is rejected.", {

  # NULL, NA, length zero
  expect_error(is_present(NULL),
               "Assertion on 'x' failed: Must be of type 'character', not 'NULL'.")

  expect_error(is_present(NA_character_),
               "Assertion on 'x' failed: Contains missing values.")

  expect_error(is_present(character(0)),
               "Assertion on 'x' failed: Must have length 1, but has length 0.")

  expect_error(is_present(""),
               "Assertion on 'x' failed: All elements must have at least 1 characters.")

  # wrong type
  expect_error(is_present(1),
               "Assertion on 'x' failed: Must be of type 'character', not 'double'.")

  expect_error(is_present(TRUE),
               "Assertion on 'x' failed: Must be of type 'character', not 'logical'")

  # wrong length
  expect_error(is_present(c("Aachen", "Bonn")),
               "Assertion on 'x' failed: Must have length 1, but has length 2.")
})

test_that("Invalid input for argument 'level' is rejected.", {

  # NULL, NA, length zero
  expect_error(is_present("Aachen", level = NULL),
               "Assertion on 'level' failed: Must be a subset of {'GEM','KRS','LAN'}, not 'NULL'.",
               fixed = TRUE)

  expect_error(is_present("Aachen", level = NA_character_),
               "Assertion on 'level' failed: Must be element of set {'GEM','KRS','LAN'}, but is 'NA'.",
               fixed = TRUE)

  expect_error(is_present("Aachen", level = character(0)),
               "Assertion on 'level' failed: Must be element of set {'GEM','KRS','LAN'}, but is not atomic scalar.",
               fixed = TRUE)

  expect_error(is_present("Aachen", level = ""),
               "Assertion on 'level' failed: Must be element of set {'GEM','KRS','LAN'}, but is ''.",
               fixed = TRUE)

  # wrong type
  expect_error(is_present("Aachen", level = 1),
               "Assertion on 'level' failed: Must be element of set {'GEM','KRS','LAN'}, but types do not match (numeric != character).",
               fixed = TRUE)

  expect_error(is_present("Aachen", level = TRUE),
               "Assertion on 'level' failed: Must be element of set {'GEM','KRS','LAN'}, but types do not match (logical != character).",
               fixed = TRUE)

  # wrong length
  expect_error(is_present("Aachen", level = c("GEM", "KRS")),
               "Assertion on 'level' failed: Must be element of set {'GEM','KRS','LAN'}, but is not atomic scalar.",
               fixed = TRUE)

  # malformed values
  expect_error(is_present("Aachen", level = "XYZ"),
               "Assertion on 'level' failed: Must be element of set {'GEM','KRS','LAN'}",
               fixed = TRUE)
})
