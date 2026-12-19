test_that("Output is a valid single geometry.", {

  # GEM
  gem <- get_bbox("Aachen")

  expect_s3_class(gem, "sfc")

  expect_equal(sf::st_geometry_type(gem) |> as.character(), "POLYGON")

  expect_length(gem, 1)

  expect_true(sf::st_is_valid(gem))

  expect_false(sf::st_is_empty(gem))

  expect_equal(sf::st_crs(gem)$epsg, 4326)

  # KRS
  krs <- get_bbox("Städteregion Aachen", level = "KRS")

  expect_s3_class(krs, "sfc")

  expect_equal(sf::st_geometry_type(krs) |> as.character(), "POLYGON")

  expect_length(krs, 1)

  expect_true(sf::st_is_valid(krs))

  expect_false(sf::st_is_empty(krs))

  expect_equal(sf::st_crs(krs)$epsg, 4326)

  # LAN
  lan <- get_bbox("Nordrhein-Westfalen", level = "LAN")

  expect_s3_class(lan, "sfc")

  expect_equal(sf::st_geometry_type(lan) |> as.character(), "POLYGON")

  expect_length(lan, 1)

  expect_true(sf::st_is_valid(lan))

  expect_false(sf::st_is_empty(lan))

  expect_equal(sf::st_crs(lan)$epsg, 4326)
})

test_that("Buffered and reprojected output is still a valid single geometry.", {

  # GEM
  gem <- get_bbox("Aachen", crs = "epsg:25832", buffer = 5000)

  expect_s3_class(gem, "sfc")

  expect_equal(sf::st_geometry_type(gem) |> as.character(), "POLYGON")

  expect_length(gem, 1)

  expect_true(sf::st_is_valid(gem))

  expect_false(sf::st_is_empty(gem))

  expect_equal(sf::st_crs(gem)$epsg, 25832)

  # KRS
  krs <- get_bbox("Städteregion Aachen", level = "KRS", crs = "epsg:25832", buffer = 5000)

  expect_s3_class(krs, "sfc")

  expect_equal(sf::st_geometry_type(krs) |> as.character(), "POLYGON")

  expect_length(krs, 1)

  expect_true(sf::st_is_valid(krs))

  expect_false(sf::st_is_empty(krs))

  expect_equal(sf::st_crs(krs)$epsg, 25832)

  # LAN
  lan <- get_bbox("Nordrhein-Westfalen", level = "LAN", crs = "epsg:25832", buffer = 5000)

  expect_s3_class(lan, "sfc")

  expect_equal(sf::st_geometry_type(lan) |> as.character(), "POLYGON")

  expect_length(lan, 1)

  expect_true(sf::st_is_valid(lan))

  expect_false(sf::st_is_empty(lan))

  expect_equal(sf::st_crs(lan)$epsg, 25832)
})

test_that("Bounding boxes for diff. crs are plausible.", {

  # GEM
  gem1 <- get_bbox("Aachen")

  bbox_gem1 <- gem1 |> sf::st_bbox() |> round(2) |> as.numeric()

  expect_equal(bbox_gem1, c(5.97, 50.65, 6.22, 50.86))

  gem2 <- get_bbox("Aachen", crs = "epsg:25832")

  bbox_gem2 <- gem2 |> sf::st_bbox() |> round(0) |> as.numeric()

  expect_equal(bbox_gem2, c(286148, 5614475, 304129, 5638323))

  # KRS
  krs1 <- get_bbox("Städteregion Aachen", level = "KRS")

  bbox_krs1 <- krs1 |> sf::st_bbox() |> round(2) |> as.numeric()

  expect_equal(bbox_krs1, c(5.97, 50.49, 6.42, 50.95))

  krs2 <- get_bbox("Städteregion Aachen", level = "KRS", crs = "epsg:25832")

  bbox_krs2 <- krs2 |> sf::st_bbox() |> round(0) |> as.numeric()

  expect_equal(bbox_krs2, c(285447, 5596780, 318760, 5648638))

  # LAN
  lan1 <- get_bbox("Nordrhein-Westfalen", level = "LAN")

  bbox_lan1 <- lan1 |> sf::st_bbox() |> round(2) |> as.numeric()

  expect_equal(bbox_lan1, c(5.87, 50.32, 9.46, 52.53))

  lan2 <- get_bbox("Nordrhein-Westfalen", level = "LAN", crs = "epsg:25832")

  bbox_lan2 <- lan2 |> sf::st_bbox() |> round(0) |> as.numeric()

  expect_equal(bbox_lan2, c(276942, 5574647, 532851, 5824765))
})

test_that("CRS argument is case-insensitive.", {

  gem1 <- get_bbox("Aachen", crs = "epsg:25832")

  expect_equal(sf::st_crs(gem1)$epsg, 25832)

  gem2 <- get_bbox("Aachen", crs = "Epsg:25832")

  expect_equal(sf::st_crs(gem2)$epsg, 25832)

  gem3 <- get_bbox("Aachen", crs = "EPSG:25832")

  expect_equal(sf::st_crs(gem3)$epsg, 25832)
})

test_that("Expected errors and warnings from valid input.", {

  # fantasy name
  expect_error(get_bbox("Atlantis"), "Name specified does not exist.")

  # wrong level
  expect_error(get_bbox("Aachen", level = "KRS") |> suppressWarnings(), "Name specified does not exist.")

  expect_error(get_bbox("Aachen", level = "LAN") |> suppressWarnings(), "Name specified does not exist.")

  # fallbacks in case of a non-unique name and partial match
  expect_warning(get_bbox("Neuenkirchen"), "Your input returned multiple objects.")

  expect_warning(expect_error(get_bbox("Freiburg"),
                              "Name specified does not exist."),
                 "Are you looking for one of these municipalities?")
})



test_that("Invalid input for argument 'x' is rejected.", {

  # NULL, NA, length zero
  expect_error(get_bbox(NULL),
               "Assertion on 'x' failed: Must be of type 'character', not 'NULL'.")

  expect_error(get_bbox(NA_character_),
               "Assertion on 'x' failed: Contains missing values.")

  expect_error(get_bbox(character(0)),
               "Assertion on 'x' failed: Must have length 1, but has length 0.")

  expect_error(get_bbox(""),
               "Assertion on 'x' failed: All elements must have at least 1 characters.")

  # wrong type
  expect_error(get_bbox(1),
               "Assertion on 'x' failed: Must be of type 'character', not 'double'.")

  expect_error(get_bbox(TRUE),
               "Assertion on 'x' failed: Must be of type 'character', not 'logical'")

  # wrong length
  expect_error(get_bbox(c("Aachen", "Bonn")),
               "Assertion on 'x' failed: Must have length 1, but has length 2.")
})

test_that("Invalid input for argument 'level' is rejected.", {

  # NULL, NA, length zero
  expect_error(get_bbox("Aachen", level = NULL),
               "Assertion on 'level' failed: Must be a subset of {'GEM','KRS','LAN'}, not 'NULL'.",
               fixed = TRUE)

  expect_error(get_bbox("Aachen", level = NA_character_),
               "Assertion on 'level' failed: Must be element of set {'GEM','KRS','LAN'}, but is 'NA'.",
               fixed = TRUE)

  expect_error(get_bbox("Aachen", level = character(0)),
               "Assertion on 'level' failed: Must be element of set {'GEM','KRS','LAN'}, but is not atomic scalar.",
               fixed = TRUE)

  expect_error(get_bbox("Aachen", level = ""),
               "Assertion on 'level' failed: Must be element of set {'GEM','KRS','LAN'}, but is ''.",
               fixed = TRUE)

  # wrong type
  expect_error(get_bbox("Aachen", level = 1),
               "Assertion on 'level' failed: Must be element of set {'GEM','KRS','LAN'}, but types do not match (numeric != character).",
               fixed = TRUE)

  expect_error(get_bbox("Aachen", level = TRUE),
               "Assertion on 'level' failed: Must be element of set {'GEM','KRS','LAN'}, but types do not match (logical != character).",
               fixed = TRUE)

  # wrong length
  expect_error(get_bbox("Aachen", level = c("GEM", "KRS")),
               "Assertion on 'level' failed: Must be element of set {'GEM','KRS','LAN'}, but is not atomic scalar.",
               fixed = TRUE)

  # malformed values
  expect_error(get_bbox("Aachen", level = "XYZ"),
               "Assertion on 'level' failed: Must be element of set {'GEM','KRS','LAN'}",
               fixed = TRUE)
})

test_that("Invalid input for argument 'crs' is rejected.", {

  # NULL, NA, length zero
  expect_error(get_bbox("Aachen", crs = NULL),
               "Assertion on 'crs' failed: Must be of type 'character', not 'NULL'.")

  expect_error(get_bbox("Aachen", crs = NA_character_),
               "Assertion on 'crs' failed: Contains missing values.")

  expect_error(get_bbox("Aachen", crs = character(0)),
               "Assertion on 'crs' failed: Must have length 1, but has length 0.")

  expect_error(get_bbox("Aachen", crs = ""),
               "Assertion on 'crs' failed: Must comply to pattern.")

  # wrong type
  expect_error(get_bbox("Aachen", crs = 4326),
               "Assertion on 'crs' failed: Must be of type 'character', not 'double'.")

  expect_error(get_bbox("Aachen", crs = TRUE),
               "Assertion on 'crs' failed: Must be of type 'character', not 'logical'.")

  # wrong length
  expect_error(get_bbox("Aachen", crs = c("epsg:4326", "epsg:25832")),
               "Assertion on 'crs' failed: Must have length 1, but has length 2.")

  # malformed values
  expect_error(get_bbox("Aachen", crs = "4326"),
               "Assertion on 'crs' failed: Must comply to pattern.")

  expect_error(get_bbox("Aachen", crs = "epsg:123"),
               "Assertion on 'crs' failed: Must comply to pattern.")

  expect_error(get_bbox("Aachen", crs = "epsg:1234567"),
               "Assertion on 'crs' failed: Must comply to pattern.")
})

test_that("Invalid input for argument 'buffer' is rejected.", {

  # NULL, NA, length zero
  expect_error(get_bbox("Aachen", buffer = NULL),
               "Assertion on 'buffer' failed: Must be of type 'numeric', not 'NULL'.")

  expect_error(get_bbox("Aachen", buffer = NA_real_),
               "Assertion on 'buffer' failed: Contains missing values.")

  expect_error(get_bbox("Aachen", buffer = numeric(0)),
               "Assertion on 'buffer' failed: Must have length 1, but has length 0.")

  # wrong type
  expect_error(get_bbox("Aachen", buffer = "xyz"),
               "Assertion on 'buffer' failed: Must be of type 'numeric', not 'character'.")

  expect_error(get_bbox("Aachen", buffer = TRUE),
               "Assertion on 'buffer' failed: Must be of type 'numeric', not 'logical'.")

  # wrong length
  expect_error(get_bbox("Aachen", buffer = c(1, 2)),
               "Assertion on 'buffer' failed: Must have length 1, but has length 2.")

  # malformed values
  expect_error(get_geometry("Aachen", buffer = -0.1),
               "Assertion on 'buffer' failed: Element 1 is not >= 0.")

  expect_error(get_geometry("Aachen", buffer = 50000.1),
               "Assertion on 'buffer' failed: Element 1 is not <= 50000.")
})
