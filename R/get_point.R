#' Get point representation of the polygon object queried from the dataset
#'
#' `r lifecycle::badge("stable")`
#'
#' @param x character. Name of administrative area.
#' @param level character. Relevant administrative level.
#' @param crs character. Spatial Reference System Identifier (EPSG).
#'
#' @return Geometry set of class `sfc_POINT`.
#' @export
#'
#' @seealso [get_geometry()], [get_bbox()]
#'
#' @examples
#' get_point("Aachen")
#' get_point("Aachen", crs = "epsg:4326")
#'
#' get_point("Städteregion Aachen", level = "KRS")
get_point <- function(x = NULL,
                      level = "GEM",
                      crs = "epsg:25832") {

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

  feat <- dplyr::filter(vg250, .data[[level]] == x)

  # filter to presumably most relevant object, i.e. with the largest population
  if (level == "GEM" && nrow(feat) > 1) {

    feat <- dplyr::filter(feat, EWZ == max(EWZ))
  }

  p <- sf::st_union(feat) |>
    sf::st_point_on_surface() |>
    suppressWarnings() |>
    sf::st_transform(crs)

  p
}
