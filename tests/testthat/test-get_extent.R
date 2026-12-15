test_that("Output class is as expected.", {

  expect_s3_class(get_extent("Aachen"), c("sfc_POLYGON", "sfc"))
})

test_that("Function working as intended.", {

  expect_equal(get_extent("Aachen") |> sf::st_coordinates() |> as.numeric() |> head(10) |> round(4),
               c(5.9749, 6.2169, 6.2169, 5.9749, 5.9749, 50.6489, 50.6489, 50.8574, 50.8574, 50.6489))

  expect_equal(get_extent("Bonn") |> sf::st_coordinates() |> as.numeric() |> head(10) |> round(4),
               c(7.0235, 7.2107, 7.2107, 7.0235, 7.0235, 50.6319, 50.6319, 50.7744, 50.7744, 50.6319))

  expect_equal(get_extent("Freiburg im Breisgau") |> sf::st_coordinates() |> as.numeric() |> head(10) |> round(4),
               c(7.6625, 7.9303, 7.9303, 7.6625, 7.6625, 47.9035, 47.9035, 48.0711, 48.0711, 47.9035))
})

test_that("LEVEL argument working as intended.", {

  expect_equal(get_extent("Städteregion Aachen", level = "KRS") |> sf::st_coordinates() |> as.numeric() |> head(10) |> round(4),
               c(5.9749, 6.4197, 6.4197, 5.9749, 5.9749, 50.4944, 50.4944, 50.9501, 50.9501, 50.4944))

  expect_equal(get_extent("Rhein-Sieg-Kreis", level = "KRS") |> sf::st_coordinates() |> as.numeric() |> head(10) |> round(4),
               c(6.8543, 7.6822, 7.6822, 6.8543, 6.8543, 50.5559, 50.5559, 50.9498, 50.9498, 50.5559))

  expect_equal(get_extent("Breisgau-Hochschwarzwald", level = "KRS") |> sf::st_coordinates() |> as.numeric() |> head(10) |> round(4),
               c(7.5297, 8.4397, 8.4397, 7.5297, 7.5297, 47.7436, 47.7436, 48.1168, 48.1168, 47.7436))



  expect_equal(get_extent("Berlin", level = "LAN") |> sf::st_coordinates() |> as.numeric() |> head(10) |> round(4),
               c(13.0883, 13.7605, 13.7605, 13.0883, 13.0883, 52.3382, 52.3382, 52.6754, 52.6754, 52.3382))

  expect_equal(get_extent("Bremen", level = "LAN") |> sf::st_coordinates() |> as.numeric() |> head(10) |> round(4),
               c(8.4817, 8.9909, 8.9909, 8.4817, 8.4817, 53.011, 53.011, 53.6101, 53.6101, 53.011))

  expect_equal(get_extent("Hamburg", level = "LAN") |> sf::st_coordinates() |> as.numeric() |> head(10) |> round(4),
               c(9.7344, 10.326, 10.326, 9.7344, 9.7344, 53.3951, 53.3951, 53.7385, 53.7385, 53.3951))
})

test_that("CRS argument working as intended.", {

  expect_equal(get_extent("Aachen", crs = "epsg:25832") |> sf::st_coordinates() |> as.numeric() |> head(10) |> round(1),
               c(286148.5, 303256.7, 304129.3, 287097, 286148.5, 5615145.9, 5614474.8, 5637653.1, 5638323.2, 5615145.9))

  expect_equal(get_extent("Bonn", crs = "epsg:25832") |> sf::st_coordinates() |> as.numeric() |> head(10) |> round(1),
               c(360219.6, 373460.2, 373843.4, 360643, 360219.6, 5610752.5, 5610416, 5626268, 5626604.1, 5610752.5))

  expect_equal(get_extent("Freiburg im Breisgau", crs = "epsg:25832") |> sf::st_coordinates() |> as.numeric() |> head(10) |> round(1),
               c(400040.1, 420058, 420316.5, 400363.3, 400040.1, 5306440.6, 5306128.5, 5324757.5, 5325069.4, 5306440.6))
})

test_that("BUFFER argument working as intended.", {

  expect_equal(get_extent("Aachen", buffer = 1000) |> sf::st_coordinates() |> as.numeric() |> head(10) |> round(4),
               c(5.9602, 5.9602, 5.9602, 5.9602, 5.9603, 5.9605, 5.9607, 5.9609, 5.9611, 5.9614))

  expect_equal(get_extent("Bonn", buffer = 1000) |> sf::st_coordinates() |> as.numeric() |> head(10) |> round(4),
               c(7.0088, 7.0088, 7.0088, 7.0089, 7.009, 7.0091, 7.0093, 7.0095, 7.0098, 7.0101))

  expect_equal(get_extent("Freiburg im Breisgau", buffer = 1000) |> sf::st_coordinates() |> as.numeric() |> head(10) |> round(4),
               c(7.6486, 7.6486, 7.6486, 7.6487, 7.6487, 7.6489, 7.649, 7.6493, 7.6495, 7.6498))



  expect_equal(get_extent("Aachen", crs = "epsg:25832", buffer = 1000) |> sf::st_coordinates() |> as.numeric() |> head(10) |> round(1),
               c(285113.6, 286062.1, 286065.8, 286072.2, 286081.5, 286093.5, 286108.3, 286125.8, 286145.9, 286168.7))

  expect_equal(get_extent("Bonn", crs = "epsg:25832", buffer = 1000) |> sf::st_coordinates() |> as.numeric() |> head(10) |> round(1),
               c(359184.6, 359607.9, 359610.8, 359616.4, 359624.9, 359636.2, 359650.3, 359667, 359686.4, 359708.5))

  expect_equal(get_extent("Freiburg im Breisgau", crs = "epsg:25832", buffer = 1000) |> sf::st_coordinates() |> as.numeric() |> head(10) |> round(1),
               c(399006.3, 399329.3, 399331.7, 399336.9, 399344.8, 399355.6, 399369.1, 399385.4, 399404.3, 399425.8))
})

test_that("In case of non-unique GEM names, geometry with largest number of inhabitants is returned.", {

  expect_equal(get_extent("Neuenkirchen") |> sf::st_coordinates() |> as.numeric() |> head(10) |> round(4) |> suppressWarnings(),
               c(7.3244, 7.4451, 7.4451, 7.3244, 7.3244, 52.1802, 52.1802, 52.2935, 52.2935, 52.1802))

  expect_equal(get_extent("Schönberg") |> sf::st_coordinates() |> as.numeric() |> head(10) |> round(4) |> suppressWarnings(),
               c(10.8273, 10.9994, 10.9994, 10.8273, 10.8273, 53.8141, 53.8141, 53.8936, 53.8936, 53.8141))

  expect_equal(get_extent("Berg") |> sf::st_coordinates() |> as.numeric() |> head(10) |> round(4) |> suppressWarnings(),
               c(11.334, 11.4289, 11.4289, 11.334, 11.334, 47.9196, 47.9196, 48, 48, 47.9196))
})

test_that("Invalid input for argument 'x' is rejected.", {

  # NULL, NA, length zero
  expect_error(get_extent(NULL),
               "Assertion on 'x' failed: Must be of type 'character', not 'NULL'.")

  expect_error(get_extent(NA_character_),
               "Assertion on 'x' failed: Contains missing values.")

  expect_error(get_extent(character(0)),
               "Assertion on 'x' failed: Must have length 1, but has length 0.")

  expect_error(get_extent(""),
               "Assertion on 'x' failed: All elements must have at least 1 characters.")

  # wrong type
  expect_error(get_extent(1),
               "Assertion on 'x' failed: Must be of type 'character', not 'double'.")

  expect_error(get_extent(TRUE),
               "Assertion on 'x' failed: Must be of type 'character', not 'logical'")

  # wrong length
  expect_error(get_extent(c("Aachen", "Bonn")),
               "Assertion on 'x' failed: Must have length 1, but has length 2.")

  # malformed values
  expect_error(get_extent("aachen"),
               "Name specified does not exist.")
})

test_that("Invalid input for argument 'level' is rejected.", {

  # NULL, NA, length zero
  expect_error(get_extent("Aachen", level = NULL),
               "Assertion on 'level' failed: Must be a subset of {'GEM','KRS','LAN'}, not 'NULL'.",
               fixed = TRUE)

  expect_error(get_extent("Aachen", level = NA_character_),
               "Assertion on 'level' failed: Must be element of set {'GEM','KRS','LAN'}, but is 'NA'.",
               fixed = TRUE)

  expect_error(get_extent("Aachen", level = character(0)),
               "Assertion on 'level' failed: Must be element of set {'GEM','KRS','LAN'}, but is not atomic scalar.",
               fixed = TRUE)

  expect_error(get_extent("Aachen", level = ""),
               "Assertion on 'level' failed: Must be element of set {'GEM','KRS','LAN'}, but is ''.",
               fixed = TRUE)

  # wrong type
  expect_error(get_extent("Aachen", level = 1),
               "Assertion on 'level' failed: Must be element of set {'GEM','KRS','LAN'}, but types do not match (numeric != character).",
               fixed = TRUE)

  expect_error(get_extent("Aachen", level = TRUE),
               "Assertion on 'level' failed: Must be element of set {'GEM','KRS','LAN'}, but types do not match (logical != character).",
               fixed = TRUE)

  # wrong length
  expect_error(get_extent("Aachen", level = c("GEM", "KRS")),
               "Assertion on 'level' failed: Must be element of set {'GEM','KRS','LAN'}, but is not atomic scalar.",
               fixed = TRUE)

  # malformed values
  expect_error(get_extent("Aachen", level = "XYZ"),
               "Assertion on 'level' failed: Must be element of set {'GEM','KRS','LAN'}",
               fixed = TRUE)
})

test_that("Invalid input for argument 'crs' is rejected.", {

  # NULL, NA, length zero
  expect_error(get_extent("Aachen", crs = NULL),
               "Assertion on 'crs' failed: Must be of type 'character', not 'NULL'.")

  expect_error(get_extent("Aachen", crs = NA_character_),
               "Assertion on 'crs' failed: Contains missing values.")

  expect_error(get_extent("Aachen", crs = character(0)),
               "Assertion on 'crs' failed: Must have length 1, but has length 0.")

  expect_error(get_extent("Aachen", crs = ""),
               "Assertion on 'crs' failed: Must comply to pattern.")

  # wrong type
  expect_error(get_extent("Aachen", crs = 4326),
               "Assertion on 'crs' failed: Must be of type 'character', not 'double'.")

  expect_error(get_extent("Aachen", crs = TRUE),
               "Assertion on 'crs' failed: Must be of type 'character', not 'logical'.")

  # wrong length
  expect_error(get_extent("Aachen", crs = c("epsg:4326", "epsg:25832")),
               "Assertion on 'crs' failed: Must have length 1, but has length 2.")

  # malformed values
  expect_error(get_extent("Aachen", crs = "4326"),
               "Assertion on 'crs' failed: Must comply to pattern.")

  expect_error(get_extent("Aachen", crs = "epsg:123"),
               "Assertion on 'crs' failed: Must comply to pattern.")

  expect_error(get_extent("Aachen", crs = "epsg:1234567"),
               "Assertion on 'crs' failed: Must comply to pattern.")
})
