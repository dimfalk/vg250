## code to prepare `vg250` dataset goes here

fname <- "vg250-ew_12-31.utm32s.shape.ebenen.zip"

base_url <- paste0("https://daten.gdz.bkg.bund.de/produkte/vg/vg250-ew_ebenen_1231/aktuell/", fname)

# download data, set timeout to 2 minutes (~64.5 MB)
options(timeout = max(120, getOption("timeout")))

utils::download.file(base_url, fname)

utils::unzip(fname)

unlink(fname)



# read data --------------------------------------------------------------------

# get version
fname_akt <- list.files(path = "dokumentation", pattern = "aktualitaet.txt", full.names = TRUE, recursive = TRUE)

version <- readr::read_lines(fname_akt[1], n_max = 1) |> as.Date(format = "%d.%m.%Y")

# get filenames
fname_gem <- list.files(path = "vg250-ew_ebenen_1231", pattern = "VG250_GEM.shp", full.names = TRUE, recursive = TRUE)

fname_krs <- list.files(path = "vg250-ew_ebenen_1231",pattern = "VG250_KRS.shp", full.names = TRUE, recursive = TRUE)

fname_lan <- list.files(path = "vg250-ew_ebenen_1231",pattern = "VG250_LAN.shp", full.names = TRUE, recursive = TRUE)

# read as sf
vg250_gem <- sf::read_sf(fname_gem) |> dplyr::select("GEN", "EWZ", "KFL")

vg250_krs <- sf::read_sf(fname_krs) |> dplyr::select("GEN")

vg250_lan <- sf::read_sf(fname_lan) |> dplyr::select("GEN")



# processing -------------------------------------------------------------------

# join levels
vg250_gemkrs <- sf::st_join(sf::st_point_on_surface(vg250_gem), vg250_krs)

vg250_gemkrslan <- sf::st_join(sf::st_point_on_surface(vg250_gemkrs), vg250_lan)

# rename columns, change order
geom <- sf::st_geometry(vg250_gem)

atab <- sf::st_drop_geometry(vg250_gemkrslan) |>
  dplyr::rename("GEM" = "GEN.x",
                "KRS" = "GEN.y",
                "LAN" = "GEN") |>
  dplyr::select("GEM", "KRS", "LAN", "EWZ", "KFL")

# discard "zero area" polygons (= water bodies at coastal areas)
vg250 <- sf::st_as_sf(atab, geom) |>
  dplyr::filter(KFL > 0) |>
  sf::st_transform("epsg:4326") |>
  sf::st_make_valid()

attr(vg250, "version") <- version



# post-processing --------------------------------------------------------------

# strip "Bodensee" from state name
vg250[["LAN"]] <- vg250[["LAN"]] |> stringr::str_remove(pattern = " \\(Bodensee\\)")

# split enclave multipolygon geometry and replace by largest polygon object
# overall, 680 objects on municipality level with true multipolygon geometry are present
obj <- c("Bremen", "Hamburg")

for (i in seq_along(obj)) {

  poly <- dplyr::filter(vg250, GEM == obj[i]) |> sf::st_cast("POLYGON")

  area <- sf::st_area(poly)

  idx <- which.max(area)

  sf::st_geometry(vg250[vg250[["GEM"]] == obj[i], ]) <- sf::st_geometry(poly[idx, ])
}



# write to disk ----------------------------------------------------------------

file.copy(from = fname_akt, to = "data-raw/aktualitaet.txt", overwrite = TRUE)

usethis::use_data(vg250, overwrite = TRUE)

unlink("dokumentation", recursive = TRUE)

unlink("vg250-ew_ebenen_1231", recursive = TRUE)
