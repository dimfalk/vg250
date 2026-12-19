# version 0.5.40

## features

- `is_present()` is no longer an internal function


## enhancements

- `get_bbox()` with `buffer = ...` now buffers the bounding box in EPSG:25832 instead of EPSG:3034
- `is_present()` is no longer internal and now accepts an additional `level` argument
- `get_centroid()` - making use of `sf::st_centroid()` - returned POINT geometries 
    outside the original (convex) POLYGON geometry in some cases. To cover this,
    `sf::st_point_on_surface()` is now used internally and the function was therefore
    consequently renamed to `get_point()`.


## bug fixes 

- 
