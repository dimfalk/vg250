#' Get original geometry information of the object queried from the dataset
#'
#' `r lifecycle::badge("stable")`
#'
#' @param x character. Name of administrative area.
#' @param level character. Relevant administrative level.
#' @param crs character. Spatial Reference System Identifier.
#'
#' @return Geometry set of class `sfc_POLYGON` or `sfc_MULTIPOLYGON`.
#' @export
#'
#' @seealso [get_centroid()], [get_extent()]
#'
#' @examples
#' get_geometry("Aachen")
#' get_geometry("Aachen", crs = "epsg:25832")
#'
#' get_geometry("Städteregion Aachen", level = "KRS")
get_geometry <- function(x = NULL,
                         level = "GEM",
                         crs = "epsg:4326") {

  # check arguments ------------------------------------------------------------

  checkmate::assert_character(x,
                              len = 1,
                              min.chars = 1,
                              any.missing = FALSE)

  allowed_level <- c("GEM", "KRS", "LAN")

  checkmate::assert_choice(level, allowed_level)

  stopifnot("Name specified does not exist." = is_present(x, level))

  checkmate::assert_character(crs,
                              len = 1,
                              pattern = "^epsg:[0-9]{4,6}$",
                              ignore.case = TRUE,
                              any.missing = FALSE)

  # ----------------------------------------------------------------------------

  feat <- dplyr::filter(vg250, get(level) == x)

  # filter to presumably most relevant object, i.e. with the largest population
  if (level == "GEM" && nrow(feat) > 1) {

    feat <- dplyr::filter(feat, EWZ == max(EWZ))
  }

  geom <- sf::st_union(feat) |>
    sf::st_transform(crs)

  geom
}
