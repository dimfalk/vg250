test_that("Output class is as expected.", {

  expect_s3_class(get_centroid("Aachen"), c("sfc_POINT", "sfc"))
})

test_that("Function working as intended.", {

  expect_equal(get_centroid("Aachen") |> sf::st_coordinates() |> as.numeric() |> round(4),
               c(6.1097, 50.7595))

  expect_equal(get_centroid("Bonn") |> sf::st_coordinates() |> as.numeric() |> round(4),
               c(7.1098, 50.7058))

  expect_equal(get_centroid("Freiburg im Breisgau") |> sf::st_coordinates() |> as.numeric() |> round(4),
               c(7.8181, 47.9927))
})

test_that("LEVEL argument working as intended.", {

  expect_equal(get_centroid("Städteregion Aachen", level = "KRS") |> sf::st_coordinates() |> as.numeric() |> round(4),
               c(6.2170, 50.7280))

  expect_equal(get_centroid("Rhein-Sieg-Kreis", level = "KRS") |> sf::st_coordinates() |> as.numeric() |> round(4),
               c(7.2342, 50.7607))

  expect_equal(get_centroid("Breisgau-Hochschwarzwald", level = "KRS") |> sf::st_coordinates() |> as.numeric() |> round(4),
               c(7.9251, 47.9250))



  expect_equal(get_centroid("Berlin", level = "LAN") |> sf::st_coordinates() |> as.numeric() |> round(4),
               c(13.4020, 52.5015))

  expect_equal(get_centroid("Bremen", level = "LAN") |> sf::st_coordinates() |> as.numeric() |> round(4),
               c(8.7477, 53.1921))

  expect_equal(get_centroid("Hamburg", level = "LAN") |> sf::st_coordinates() |> as.numeric() |> round(4),
               c(10.0270, 53.5446))
})

test_that("CRS argument working as intended.", {

  expect_equal(get_centroid("Aachen", crs = "epsg:25832") |> sf::st_coordinates() |> as.numeric() |> round(1),
               c(296160.6, 5627069.2))

  expect_equal(get_centroid("Bonn", crs = "epsg:25832") |> sf::st_coordinates() |> as.numeric() |> round(1),
               c(366536.4, 5618811.5))

  expect_equal(get_centroid("Freiburg im Breisgau", crs = "epsg:25832") |> sf::st_coordinates() |> as.numeric() |> round(1),
               c(411822.5, 5316159.4))
})

test_that("In case of non-unique GEM names, geometry with largest number of inhabitants is returned.", {

  expect_equal(get_centroid("Neuenkirchen") |> sf::st_coordinates() |> as.numeric() |> round(4) |> suppressWarnings(),
               c(7.3763, 52.2359))

  expect_equal(get_centroid("Schönberg") |> sf::st_coordinates() |> as.numeric() |> round(4) |> suppressWarnings(),
               c(10.9221, 53.8508))

  expect_equal(get_centroid("Berg") |> sf::st_coordinates() |> as.numeric() |> round(4) |> suppressWarnings(),
               c(11.3798, 47.9592))
})

test_that("Invalid input for argument 'x' is rejected.", {

  # NULL, NA, length zero
  expect_error(get_centroid(NULL),
               "Assertion on 'x' failed: Must be of type 'character', not 'NULL'.")

  expect_error(get_centroid(NA_character_),
               "Assertion on 'x' failed: Contains missing values.")

  expect_error(get_centroid(character(0)),
               "Assertion on 'x' failed: Must have length 1, but has length 0.")

  expect_error(get_centroid(""),
               "Assertion on 'x' failed: All elements must have at least 1 characters.")

  # wrong type
  expect_error(get_centroid(1),
               "Assertion on 'x' failed: Must be of type 'character', not 'double'.")

  expect_error(get_centroid(TRUE),
               "Assertion on 'x' failed: Must be of type 'character', not 'logical'")

  # wrong length
  expect_error(get_centroid(c("Aachen", "Bonn")),
               "Assertion on 'x' failed: Must have length 1, but has length 2.")

  # malformed values
  expect_error(get_centroid("aachen"),
               "Name specified does not exist.")
})

test_that("Invalid input for argument 'level' is rejected.", {

  # NULL, NA, length zero
  expect_error(get_centroid("Aachen", level = NULL),
               "Assertion on 'level' failed: Must be a subset of {'GEM','KRS','LAN'}, not 'NULL'.",
               fixed = TRUE)

  expect_error(get_centroid("Aachen", level = NA_character_),
               "Assertion on 'level' failed: Must be element of set {'GEM','KRS','LAN'}, but is 'NA'.",
               fixed = TRUE)

  expect_error(get_centroid("Aachen", level = character(0)),
               "Assertion on 'level' failed: Must be element of set {'GEM','KRS','LAN'}, but is not atomic scalar.",
               fixed = TRUE)

  expect_error(get_centroid("Aachen", level = ""),
               "Assertion on 'level' failed: Must be element of set {'GEM','KRS','LAN'}, but is ''.",
               fixed = TRUE)

  # wrong type
  expect_error(get_centroid("Aachen", level = 1),
               "Assertion on 'level' failed: Must be element of set {'GEM','KRS','LAN'}, but types do not match (numeric != character).",
               fixed = TRUE)

  expect_error(get_centroid("Aachen", level = TRUE),
               "Assertion on 'level' failed: Must be element of set {'GEM','KRS','LAN'}, but types do not match (logical != character).",
               fixed = TRUE)

  # wrong length
  expect_error(get_centroid("Aachen", level = c("GEM", "KRS")),
               "Assertion on 'level' failed: Must be element of set {'GEM','KRS','LAN'}, but is not atomic scalar.",
               fixed = TRUE)

  # malformed values
  expect_error(get_centroid("Aachen", level = "XYZ"),
               "Assertion on 'level' failed: Must be element of set {'GEM','KRS','LAN'}",
               fixed = TRUE)
})

test_that("Invalid input for argument 'crs' is rejected.", {

  # NULL, NA, length zero
  expect_error(get_centroid("Aachen", crs = NULL),
               "Assertion on 'crs' failed: Must be of type 'character', not 'NULL'.")

  expect_error(get_centroid("Aachen", crs = NA_character_),
               "Assertion on 'crs' failed: Contains missing values.")

  expect_error(get_centroid("Aachen", crs = character(0)),
               "Assertion on 'crs' failed: Must have length 1, but has length 0.")

  expect_error(get_centroid("Aachen", crs = ""),
               "Assertion on 'crs' failed: Must comply to pattern.")

  # wrong type
  expect_error(get_centroid("Aachen", crs = 4326),
               "Assertion on 'crs' failed: Must be of type 'character', not 'double'.")

  expect_error(get_centroid("Aachen", crs = TRUE),
               "Assertion on 'crs' failed: Must be of type 'character', not 'logical'.")

  # wrong length
  expect_error(get_centroid("Aachen", crs = c("epsg:4326", "epsg:25832")),
               "Assertion on 'crs' failed: Must have length 1, but has length 2.")

  # malformed values
  expect_error(get_centroid("Aachen", crs = "4326"),
               "Assertion on 'crs' failed: Must comply to pattern.")

  expect_error(get_centroid("Aachen", crs = "epsg:123"),
               "Assertion on 'crs' failed: Must comply to pattern.")

  expect_error(get_centroid("Aachen", crs = "epsg:1234567"),
               "Assertion on 'crs' failed: Must comply to pattern.")
})
