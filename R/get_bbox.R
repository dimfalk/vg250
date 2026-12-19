#' Get bounding box representation of the polygon object queried from the dataset
#'
#' `r lifecycle::badge("stable")`
#'
#' @param x character. Name of administrative area.
#' @param level character. Relevant administrative level.
#' @param crs character. Spatial Reference System Identifier (EPSG).
#' @param buffer numeric. Margin extension in meters. Without buffering per default.
#'
#' @return Geometry set of class `sfc_POLYGON`.
#' @export
#'
#' @seealso [get_geometry()], [get_point()]
#'
#' @examples
#' get_bbox("Aachen")
#' get_bbox("Aachen", buffer = 5000)
#' get_bbox("Aachen", crs = "epsg:4326")
#'
#' get_bbox("Städteregion Aachen", level = "KRS")
get_bbox <- function(x = NULL,
                     level = "GEM",
                     crs = "epsg:25832",
                     buffer = 0) {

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

  checkmate::assert_numeric(buffer,
                            len = 1,
                            lower = 0,
                            upper = 50000,
                            any.missing = FALSE)

  # ----------------------------------------------------------------------------

  feat <- dplyr::filter(vg250, .data[[level]] == x)

  # filter to presumably most relevant object, i.e. with the largest population
  if (level == "GEM" && nrow(feat) > 1) {

    feat <- dplyr::filter(feat, EWZ == max(EWZ))
  }

  bbox <- sf::st_bbox(feat) |> sf::st_as_sfc()

  # eventually extend margins according to specification
  if (buffer > 0) {

    # NOTE: temporarily fixes an s2 related issue in r-spatial/sf#1692
    bbox <- sf::st_transform(bbox, "epsg:25832") |> sf::st_buffer(dist = buffer)
  }

  # eventually reproject geometry to target crs
  if (sf::st_crs(bbox) != sf::st_crs(crs)) {

    bbox <- sf::st_transform(bbox, crs)
  }

  bbox
}
