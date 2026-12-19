# version 0.5.37

## features

- `is_municipality()` is no longer an internal function


## enhancements

- `get_extent()` with `buffer = ...` now buffers the bounding box in EPSG:3034 instead of EPSG:25832
- renamed `is_municipality()` to `is_present()` with additional `level` argument
- `get_centroid()` - making use of `sf::st_centroid()` - returned POINT geometries 
    outside the original (convex) POLYGON geometry in some cases. To cover this,
    `sf::st_point_on_surface()` is now used internally and the function was therefore
    consequently renamed to `get_point()`.


## bug fixes 

- 
