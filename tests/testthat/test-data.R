test_that("vg250 has the expected structure.", {

  # class
  expect_s3_class(vg250, "sf")

  # dimensions
  expect_equal(dim(vg250), c(10949, 6))

  # colnames
  expect_named(vg250, c("GEM", "KRS", "LAN", "EWZ", "KFL", "geom"))

  # data types
  expect_type(vg250$GEM, "character")

  expect_type(vg250$KRS, "character")

  expect_type(vg250$LAN, "character")

  expect_true(is.numeric(vg250$EWZ))

  expect_true(is.numeric(vg250$KFL))

  # geometry
  expect_equal(sf::st_crs(vg250)$epsg, 4326)

  expect_equal(sf::st_bbox(vg250) |> as.numeric(), c(5.8662504,
                                                     47.2701236,
                                                     15.0418157,
                                                     55.0587777))

  expect_true(all(sf::st_geometry_type(vg250) %in% c("POLYGON", "MULTIPOLYGON")))

  expect_s3_class(attr(vg250, "version"), "Date")
})

test_that("vg250 geometries are valid and non-empty.", {

  expect_true(all(sf::st_is_valid(vg250)))

  expect_false(any(sf::st_is_empty(vg250)))
})

test_that("vg250 attributes are complete.", {

  expect_false(anyNA(vg250[c("GEM", "KRS", "LAN", "EWZ", "KFL")] |> sf::st_drop_geometry()))

  expect_length(unique(vg250$LAN), 16)

  expect_false(any(duplicated(vg250)))
})

test_that("vg250 EWZ & KFL values are plausible.", {

  expect_true(all(vg250$KFL > 0))

  expect_true(all(vg250$EWZ >= 0))

  expect_equal(sum(vg250$EWZ), 83467117)

  expect_equal(sum(vg250$KFL), 357675.5)
})
