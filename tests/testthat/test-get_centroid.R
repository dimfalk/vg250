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

test_that("Fallbacks working as intended.", {

  expect_error(get_centroid("Aix La Chapelle"))

  expect_error(get_centroid("Freiburg") |> suppressWarnings())

  expect_warning(get_centroid("Roth"))
})
