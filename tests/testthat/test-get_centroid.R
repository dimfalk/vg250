test_that("Output is a valid single geometry.", {

  # GEM
  gem <- get_centroid("Aachen")

  expect_s3_class(gem, "sfc")

  expect_equal(sf::st_geometry_type(gem) |> as.character(), "POINT")

  expect_length(gem, 1)

  expect_true(sf::st_is_valid(gem))

  expect_false(sf::st_is_empty(gem))

  expect_equal(sf::st_crs(gem)$epsg, 4326)

  # KRS
  krs <- get_centroid("Städteregion Aachen", level = "KRS")

  expect_s3_class(krs, "sfc")

  expect_equal(sf::st_geometry_type(krs) |> as.character(), "POINT")

  expect_length(krs, 1)

  expect_true(sf::st_is_valid(krs))

  expect_false(sf::st_is_empty(krs))

  expect_equal(sf::st_crs(krs)$epsg, 4326)

  # LAN
  lan <- get_centroid("Nordrhein-Westfalen", level = "LAN")

  expect_s3_class(lan, "sfc")

  expect_equal(sf::st_geometry_type(lan) |> as.character(), "POINT")

  expect_length(lan, 1)

  expect_true(sf::st_is_valid(lan))

  expect_false(sf::st_is_empty(lan))

  expect_equal(sf::st_crs(lan)$epsg, 4326)
})

test_that("Coordinates for diff. crs are plausible.", {

  # GEM
  gem1 <- get_centroid("Aachen")

  coords_gem1 <- gem1 |> sf::st_coordinates() |> round(2) |> as.numeric()

  expect_equal(coords_gem1, c(6.11, 50.76))

  gem2 <- get_centroid("Aachen", crs = "epsg:25832")

  coords_gem2 <- gem2 |> sf::st_coordinates() |> round(0) |> as.numeric()

  expect_equal(coords_gem2, c(296161, 5627069))

  # KRS
  krs1 <- get_centroid("Städteregion Aachen", level = "KRS")

  coords_krs1 <- krs1 |> sf::st_coordinates() |> round(2) |> as.numeric()

  expect_equal(coords_krs1, c(6.22, 50.73))

  krs2 <- get_centroid("Städteregion Aachen", level = "KRS", crs = "epsg:25832")

  coords_krs2 <- krs2 |> sf::st_coordinates() |> round(0) |> as.numeric()

  expect_equal(coords_krs2, c(303594, 5623274))

  # LAN
  lan1 <- get_centroid("Nordrhein-Westfalen", level = "LAN")

  coords_lan1 <- lan1 |> sf::st_coordinates() |> round(2) |> as.numeric()

  expect_equal(coords_lan1, c(7.55, 51.48))

  lan2 <- get_centroid("Nordrhein-Westfalen", level = "LAN", crs = "epsg:25832")

  coords_lan2 <- lan2 |> sf::st_coordinates() |> round(0) |> as.numeric()

  expect_equal(coords_lan2, c(399593, 5703962))
})

test_that("CRS argument is case-insensitive.", {

  gem1 <- get_centroid("Aachen", crs = "epsg:25832")

  expect_equal(sf::st_crs(gem1)$epsg, 25832)

  gem2 <- get_centroid("Aachen", crs = "Epsg:25832")

  expect_equal(sf::st_crs(gem2)$epsg, 25832)

  gem3 <- get_centroid("Aachen", crs = "EPSG:25832")

  expect_equal(sf::st_crs(gem3)$epsg, 25832)
})

test_that("Expected errors and warnings from valid input.", {

  # fantasy name
  expect_error(get_centroid("Atlantis"), "Name specified does not exist.")

  # wrong level
  expect_error(get_centroid("Aachen", level = "KRS") |> suppressWarnings(), "Name specified does not exist.")

  expect_error(get_centroid("Aachen", level = "LAN") |> suppressWarnings(), "Name specified does not exist.")

  # fallbacks in case of a non-unique name and partial match
  expect_warning(get_centroid("Neuenkirchen"), "Your input returned multiple objects.")

  expect_warning(expect_error(get_centroid("Freiburg"),
                              "Name specified does not exist."),
                 "Are you looking for one of these municipalities?")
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
