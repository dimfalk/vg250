test_that("Output class is as expected.", {

  expect_s3_class(get_geometry("Aachen"), c("sfc_POLYGON", "sfc"))
})

test_that("Function working as intended.", {

  expect_equal(get_geometry("Aachen") |> sf::st_coordinates() |> as.numeric() |> head(10) |> round(4),
               c(6.1918, 6.1911, 6.1899, 6.1887, 6.1877, 6.1864, 6.1845, 6.1805, 6.1769, 6.175))

  expect_equal(get_geometry("Bonn") |> sf::st_coordinates() |> as.numeric() |> head(10) |> round(4),
               c(7.1272, 7.1253, 7.1246, 7.1239, 7.123, 7.1223, 7.1212, 7.1202, 7.1189, 7.1177))

  expect_equal(get_geometry("Freiburg im Breisgau") |> sf::st_coordinates() |> as.numeric() |> head(10) |> round(4),
               c(7.8052, 7.8061, 7.8057, 7.8039, 7.8012, 7.7961, 7.7956, 7.7971, 7.7953, 7.7929))
})

test_that("LEVEL argument working as intended.", {

  expect_equal(get_geometry("Städteregion Aachen", level = "KRS") |> sf::st_coordinates() |> as.numeric() |> head(10) |> round(4),
               c(6.2049, 6.2046, 6.2042, 6.2037, 6.2028, 6.2017, 6.2004, 6.1988, 6.198, 6.1973))

  expect_equal(get_geometry("Rhein-Sieg-Kreis", level = "KRS") |> sf::st_coordinates() |> as.numeric() |> head(10) |> round(4),
               c(7.1223, 7.124, 7.1206, 7.1092, 7.1062, 7.1053, 7.1037, 7.102, 7.0989, 7.0975))

  expect_equal(get_geometry("Breisgau-Hochschwarzwald", level = "KRS") |> sf::st_coordinates() |> as.numeric() |> head(10) |> round(4),
               c(7.9834, 7.9843, 7.9916, 7.9963, 7.9996, 8.0039, 8.0057, 8.0076, 8.0098, 8.0126))



  expect_equal(get_geometry("Berlin", level = "LAN") |> sf::st_coordinates() |> as.numeric() |> head(10) |> round(4),
               c(13.4794, 13.4771, 13.4754, 13.4718, 13.466, 13.4595, 13.4524, 13.4508, 13.4551, 13.4579))

  expect_equal(get_geometry("Bremen", level = "LAN") |> sf::st_coordinates() |> as.numeric() |> head(10) |> round(4),
               c(8.497, 8.4921, 8.4915, 8.4898, 8.4897, 8.4885, 8.4853, 8.4817, 8.4826, 8.4844))

  expect_equal(get_geometry("Hamburg", level = "LAN") |> sf::st_coordinates() |> as.numeric() |> head(10) |> round(4),
               c(10.1852, 10.1798, 10.178, 10.1714, 10.1682, 10.166, 10.1629, 10.1615, 10.1615, 10.1565))
})

test_that("CRS argument working as intended.", {

  expect_equal(get_geometry("Aachen", crs = "epsg:25832") |> sf::st_coordinates() |> as.numeric() |> head(10) |> round(1),
               c(301543, 301489.4, 301409.2, 301325.6, 301253.7, 301162.9, 301026.9, 300736.4, 300482.7, 300349.8))

  expect_equal(get_geometry("Bonn", crs = "epsg:25832") |> sf::st_coordinates() |> as.numeric() |> head(10) |> round(1),
               c(367949.1, 367818.5, 367772.5, 367722.3, 367656.2, 367605.9, 367527.6, 367454.9, 367363.3, 367280.2))

  expect_equal(get_geometry("Freiburg im Breisgau", crs = "epsg:25832") |> sf::st_coordinates() |> as.numeric() |> head(10) |> round(1),
               c(410985.1, 411051.8, 411018.4, 410880.5, 410683.6, 410297.8, 410259.9, 410371.1, 410230.8, 410048.8))
})

test_that("In case of non-unique GEM names, geometry with largest number of inhabitants is returned.", {

  expect_equal(get_geometry("Neuenkirchen") |> sf::st_coordinates() |> as.numeric() |> head(10) |> round(4) |> suppressWarnings(),
               c(7.3784, 7.3669, 7.3657, 7.3656, 7.3616, 7.351, 7.3456, 7.337, 7.3295, 7.3295))

  expect_equal(get_geometry("Schönberg") |> sf::st_coordinates() |> as.numeric() |> head(10) |> round(4) |> suppressWarnings(),
               c(10.9784, 10.9766, 10.9756, 10.9747, 10.9733, 10.9715, 10.9695, 10.9693, 10.9688, 10.9685))

  expect_equal(get_geometry("Berg") |> sf::st_coordinates() |> as.numeric() |> head(10) |> round(4) |> suppressWarnings(),
               c(11.4097, 11.4098, 11.4054, 11.4026, 11.4005, 11.399, 11.3989, 11.3994, 11.3989, 11.3993))
})

test_that("Invalid input for argument 'x' is rejected.", {

  # NULL, NA, length zero
  expect_error(get_geometry(NULL),
               "Assertion on 'x' failed: Must be of type 'character', not 'NULL'.")

  expect_error(get_geometry(NA_character_),
               "Assertion on 'x' failed: Contains missing values.")

  expect_error(get_geometry(character(0)),
               "Assertion on 'x' failed: Must have length 1, but has length 0.")

  expect_error(get_geometry(""),
               "Assertion on 'x' failed: All elements must have at least 1 characters.")

  # wrong type
  expect_error(get_geometry(1),
               "Assertion on 'x' failed: Must be of type 'character', not 'double'.")

  expect_error(get_geometry(TRUE),
               "Assertion on 'x' failed: Must be of type 'character', not 'logical'")

  # wrong length
  expect_error(get_geometry(c("Aachen", "Bonn")),
               "Assertion on 'x' failed: Must have length 1, but has length 2.")

  # malformed values
  expect_error(get_geometry("aachen"),
               "Name specified does not exist.")
})

test_that("Invalid input for argument 'level' is rejected.", {

  # NULL, NA, length zero
  expect_error(get_geometry("Aachen", level = NULL),
               "Assertion on 'level' failed: Must be a subset of {'GEM','KRS','LAN'}, not 'NULL'.",
               fixed = TRUE)

  expect_error(get_geometry("Aachen", level = NA_character_),
               "Assertion on 'level' failed: Must be element of set {'GEM','KRS','LAN'}, but is 'NA'.",
               fixed = TRUE)

  expect_error(get_geometry("Aachen", level = character(0)),
               "Assertion on 'level' failed: Must be element of set {'GEM','KRS','LAN'}, but is not atomic scalar.",
               fixed = TRUE)

  expect_error(get_geometry("Aachen", level = ""),
               "Assertion on 'level' failed: Must be element of set {'GEM','KRS','LAN'}, but is ''.",
               fixed = TRUE)

  # wrong type
  expect_error(get_geometry("Aachen", level = 1),
               "Assertion on 'level' failed: Must be element of set {'GEM','KRS','LAN'}, but types do not match (numeric != character).",
               fixed = TRUE)

  expect_error(get_geometry("Aachen", level = TRUE),
               "Assertion on 'level' failed: Must be element of set {'GEM','KRS','LAN'}, but types do not match (logical != character).",
               fixed = TRUE)

  # wrong length
  expect_error(get_geometry("Aachen", level = c("GEM", "KRS")),
               "Assertion on 'level' failed: Must be element of set {'GEM','KRS','LAN'}, but is not atomic scalar.",
               fixed = TRUE)

  # malformed values
  expect_error(get_geometry("Aachen", level = "XYZ"),
               "Assertion on 'level' failed: Must be element of set {'GEM','KRS','LAN'}",
               fixed = TRUE)
})

test_that("Invalid input for argument 'crs' is rejected.", {

  # NULL, NA, length zero
  expect_error(get_geometry("Aachen", crs = NULL),
               "Assertion on 'crs' failed: Must be of type 'character', not 'NULL'.")

  expect_error(get_geometry("Aachen", crs = NA_character_),
               "Assertion on 'crs' failed: Contains missing values.")

  expect_error(get_geometry("Aachen", crs = character(0)),
               "Assertion on 'crs' failed: Must have length 1, but has length 0.")

  expect_error(get_geometry("Aachen", crs = ""),
               "Assertion on 'crs' failed: Must comply to pattern.")

  # wrong type
  expect_error(get_geometry("Aachen", crs = 4326),
               "Assertion on 'crs' failed: Must be of type 'character', not 'double'.")

  expect_error(get_geometry("Aachen", crs = TRUE),
               "Assertion on 'crs' failed: Must be of type 'character', not 'logical'.")

  # wrong length
  expect_error(get_geometry("Aachen", crs = c("epsg:4326", "epsg:25832")),
               "Assertion on 'crs' failed: Must have length 1, but has length 2.")

  # malformed values
  expect_error(get_geometry("Aachen", crs = "4326"),
               "Assertion on 'crs' failed: Must comply to pattern.")

  expect_error(get_geometry("Aachen", crs = "epsg:123"),
               "Assertion on 'crs' failed: Must comply to pattern.")

  expect_error(get_geometry("Aachen", crs = "epsg:1234567"),
               "Assertion on 'crs' failed: Must comply to pattern.")
})
