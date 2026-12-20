
<!-- README.md is generated from README.Rmd. Please edit that file -->

# vg250

<!-- badges: start -->

[![R-CMD-check](https://github.com/dimfalk/vg250/actions/workflows/R-CMD-check.yaml/badge.svg)](https://github.com/dimfalk/vg250/actions/workflows/R-CMD-check.yaml)
[![Codecov](https://codecov.io/gh/dimfalk/vg250/graph/badge.svg)](https://app.codecov.io/gh/dimfalk/vg250)
<!-- badges: end -->

vg250 aims to provide access to VG250 dataset in order to derive spatial
information for a chosen administrative level for various applications.

Since I found myself in the need of spatial information on a
municipality level (original geometry, bounding box, points) for
convenience reasons quite often, the decision was made to centralize
associated data and functions based on `{sf}` in a separate package to
simplify access and maintenance.

## Installation

You can install the development version of {vg250} with:

``` r
# install.packages("pak")
pak::pak("dimfalk/vg250")
```

and load the package via

``` r
library("vg250")
#> 0.5.40
```

## Getting started

Just to provide a few quick insights on the use of this package:

``` r
name <- "Aachen"

# fetch data
ext <- get_bbox(name)
ext
#> Geometry set for 1 feature 
#> Geometry type: POLYGON
#> Dimension:     XY
#> Bounding box:  xmin: 286826.6 ymin: 5614563 xmax: 303464.1 ymax: 5638096
#> Projected CRS: ETRS89 / UTM zone 32N
#> POLYGON ((286826.6 5614563, 303464.1 5614563, 3...

buff <- get_bbox(name, buffer = 5000)
buff
#> Geometry set for 1 feature 
#> Geometry type: POLYGON
#> Dimension:     XY
#> Bounding box:  xmin: 281826.6 ymin: 5609563 xmax: 308464.1 ymax: 5643096
#> Projected CRS: ETRS89 / UTM zone 32N
#> POLYGON ((281826.6 5614563, 281826.6 5638096, 2...

geom <- get_geometry(name)
geom
#> Geometry set for 1 feature 
#> Geometry type: MULTIPOLYGON
#> Dimension:     XY
#> Bounding box:  xmin: 286826.6 ymin: 5614563 xmax: 303464.1 ymax: 5638096
#> Projected CRS: ETRS89 / UTM zone 32N
#> MULTIPOLYGON (((301659.6 5615975, 301710.8 5615...

p <- get_point(name)
p
#> Geometry set for 1 feature 
#> Geometry type: POINT
#> Dimension:     XY
#> Bounding box:  xmin: 296252.8 ymin: 5627084 xmax: 296252.8 ymax: 5627084
#> Projected CRS: ETRS89 / UTM zone 32N
#> POINT (296252.8 5627084)

# inspect visually
library("ggplot2")
#> Warning: Paket 'ggplot2' wurde unter R Version 4.6.2 erstellt

ggplot() + 
  geom_sf(data = buff) + 
  geom_sf(data = ext, col = "green") + 
  geom_sf(data = geom, col = "red") + 
  geom_sf(data = p, col = "blue")
```

<img src="man/figures/README-example-1.png" alt="" width="100%" />

This information can now be used to e.g. create masks to crop raster
data, select vector features, perform spatial joins, construct API
calls, etc.

``` r
# convert to SpatExtent object when working with `{terra}`
terra::vect(ext) |> terra::ext()
#> SpatExtent : 286826.58502767968, 303464.1102803658, 5614563.1107529206, 5638095.5928353108 (xmin, xmax, ymin, ymax)

# select vector features by p
sf::st_filter(vg250, p)
#> Simple feature collection with 1 feature and 5 fields
#> Geometry type: MULTIPOLYGON
#> Dimension:     XY
#> Bounding box:  xmin: 286826.6 ymin: 5614563 xmax: 303464.1 ymax: 5638096
#> Projected CRS: ETRS89 / UTM zone 32N
#> # A tibble: 1 × 6
#>   GEM    KRS                 LAN             EWZ   KFL                      geom
#> * <chr>  <chr>               <chr>         <dbl> <dbl>        <MULTIPOLYGON [m]>
#> 1 Aachen Städteregion Aachen Nordrhein-W… 263703  161. (((301659.6 5615975, 301…

# join attributes spatially to p
sf::st_intersection(vg250, p)
#> Simple feature collection with 1 feature and 5 fields
#> Geometry type: POINT
#> Dimension:     XY
#> Bounding box:  xmin: 296252.8 ymin: 5627084 xmax: 296252.8 ymax: 5627084
#> Projected CRS: ETRS89 / UTM zone 32N
#> # A tibble: 1 × 6
#>   GEM    KRS                 LAN             EWZ   KFL               geom
#> * <chr>  <chr>               <chr>         <dbl> <dbl>        <POINT [m]>
#> 1 Aachen Städteregion Aachen Nordrhein-W… 263703  161. (296252.8 5627084)

# construct API queries
sf::st_bbox(ext) |> as.numeric() |> round(0) |> paste0(collapse = ",") |> paste0("&bbox=", x = _)
#> [1] "&bbox=286827,5614563,303464,5638096"
```

Note: The VG250 dataset itself can be accessed via `vg250`:

``` r
vg250
#> Simple feature collection with 10949 features and 5 fields
#> Geometry type: GEOMETRY
#> Dimension:     XY
#> Bounding box:  xmin: 280371.1 ymin: 5235856 xmax: 921292.4 ymax: 6101487
#> Projected CRS: ETRS89 / UTM zone 32N
#> # A tibble: 10,949 × 6
#>    GEM                 KRS         LAN      EWZ    KFL                      geom
#>    <chr>               <chr>       <chr>  <dbl>  <dbl>             <POLYGON [m]>
#>  1 Flensburg           Flensburg   Schl…  95568  56.7  ((526513.8 6075133, 5265…
#>  2 Kiel                Kiel        Schl… 251842 119.   ((575797.3 6032311, 5758…
#>  3 Lübeck              Lübeck      Schl… 217061 214.   ((623191.6 5983592, 6232…
#>  4 Neumünster          Neumünster  Schl…  80145  71.7  ((565015.7 6000638, 5651…
#>  5 Brunsbüttel         Dithmarsch… Schl…  12640  65.2  ((510789.9 5977425, 5109…
#>  6 Heide               Dithmarsch… Schl…  22125  32.0  ((507868.4 6006378, 5078…
#>  7 Averlak             Dithmarsch… Schl…    595   9.06 ((513955.5 5978274, 5140…
#>  8 Brickeln            Dithmarsch… Schl…    185   6.07 ((516776.4 5985886, 5168…
#>  9 Buchholz            Dithmarsch… Schl…    998  14.6  ((512914.5 5983594, 5129…
#> 10 Burg (Dithmarschen) Dithmarsch… Schl…   4079  11.2  ((518403.8 5985018, 5195…
#> # ℹ 10,939 more rows

# check version attribute
attr(vg250, "version")
#> [1] "2025-12-31"
```
