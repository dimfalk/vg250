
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
#> 0.5.35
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
#> Bounding box:  xmin: 5.974861 ymin: 50.64886 xmax: 6.216912 ymax: 50.85735
#> Geodetic CRS:  WGS 84
#> POLYGON ((5.974861 50.64886, 6.216912 50.64886,...

buff <- get_bbox(name, buffer = 5000)
buff
#> Geometry set for 1 feature 
#> Geometry type: POLYGON
#> Dimension:     XY
#> Bounding box:  xmin: 5.901323 ymin: 50.60232 xmax: 6.29045 ymax: 50.9039
#> Geodetic CRS:  WGS 84
#> POLYGON ((5.90165 50.64884, 5.901323 50.85733, ...

geom <- get_geometry(name)
geom
#> Geometry set for 1 feature 
#> Geometry type: MULTIPOLYGON
#> Dimension:     XY
#> Bounding box:  xmin: 5.974861 ymin: 50.64886 xmax: 6.216912 ymax: 50.85735
#> Geodetic CRS:  WGS 84
#> MULTIPOLYGON (((6.191826 50.66296, 6.191057 50....

p <- get_point(name)
#> Warning in st_point_on_surface.sfc(sf::st_union(feat)): st_point_on_surface may
#> not give correct results for longitude/latitude data
p
#> Geometry set for 1 feature 
#> Geometry type: POINT
#> Dimension:     XY
#> Bounding box:  xmin: 6.111498 ymin: 50.75994 xmax: 6.111498 ymax: 50.75994
#> Geodetic CRS:  WGS 84
#> POINT (6.111498 50.75994)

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
#> SpatExtent : 5.9748614000000009, 6.2169124999999994, 50.648864699999997, 50.857353499999995 (xmin, xmax, ymin, ymax)

# select vector features by p
sf::st_filter(vg250, p)
#> Simple feature collection with 1 feature and 5 fields
#> Geometry type: MULTIPOLYGON
#> Dimension:     XY
#> Bounding box:  xmin: 5.974861 ymin: 50.64886 xmax: 6.216912 ymax: 50.85735
#> Geodetic CRS:  WGS 84
#> # A tibble: 1 × 6
#>   GEM    KRS                 LAN             EWZ   KFL                      geom
#> * <chr>  <chr>               <chr>         <dbl> <dbl>        <MULTIPOLYGON [°]>
#> 1 Aachen Städteregion Aachen Nordrhein-W… 263703  161. (((6.191826 50.66296, 6.…

# join attributes spatially to p
sf::st_intersection(vg250, p)
#> Simple feature collection with 1 feature and 5 fields
#> Geometry type: POINT
#> Dimension:     XY
#> Bounding box:  xmin: 6.111498 ymin: 50.75994 xmax: 6.111498 ymax: 50.75994
#> Geodetic CRS:  WGS 84
#> # A tibble: 1 × 6
#>   GEM    KRS                 LAN             EWZ   KFL                geom
#> * <chr>  <chr>               <chr>         <dbl> <dbl>         <POINT [°]>
#> 1 Aachen Städteregion Aachen Nordrhein-W… 263703  161. (6.111498 50.75994)

# construct API queries
sf::st_bbox(ext) |> as.numeric() |> round(4) |> paste0(collapse = ",") |> paste0("&bbox=", x = _)
#> [1] "&bbox=5.9749,50.6489,6.2169,50.8574"
```

Note: The VG250 dataset itself can be accessed via `vg250`:

``` r
vg250
#> Simple feature collection with 10949 features and 5 fields
#> Geometry type: GEOMETRY
#> Dimension:     XY
#> Bounding box:  xmin: 5.86625 ymin: 47.27012 xmax: 15.04182 ymax: 55.05878
#> Geodetic CRS:  WGS 84
#> # A tibble: 10,949 × 6
#>    GEM                 KRS         LAN      EWZ    KFL                      geom
#>    <chr>               <chr>       <chr>  <dbl>  <dbl>        <MULTIPOLYGON [°]>
#>  1 Flensburg           Flensburg   Schl…  95568  56.7  (((9.412137 54.82382, 9.…
#>  2 Kiel                Kiel        Schl… 251842 119.   (((10.1676 54.43294, 10.…
#>  3 Lübeck              Lübeck      Schl… 217061 214.   (((10.87526 53.98833, 10…
#>  4 Neumünster          Neumünster  Schl…  80145  71.7  (((9.991971 54.14988, 9.…
#>  5 Brunsbüttel         Dithmarsch… Schl…  12640  65.2  (((9.166074 53.94532, 9.…
#>  6 Heide               Dithmarsch… Schl…  22125  32.0  (((9.121658 54.20769, 9.…
#>  7 Averlak             Dithmarsch… Schl…    595   9.06 (((9.212443 53.95312, 9.…
#>  8 Brickeln            Dithmarsch… Schl…    185   6.07 (((9.255627 54.02135, 9.…
#>  9 Buchholz            Dithmarsch… Schl…    998  14.6  (((9.182763 53.99953, 9.…
#> 10 Burg (Dithmarschen) Dithmarsch… Schl…   4079  11.2  (((9.277097 54.01499, 9.…
#> # ℹ 10,939 more rows

# check version attribute
attr(vg250, "version")
#> [1] "2025-12-31"
```
