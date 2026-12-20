# version 0.5.40

Cumulative changes since 0.5.0

## breaking changes

- `get_extent()` renamed to `get_bbox()`
- `get_centroid()` renamed to `get_point()`; it now uses `sf::st_point_on_surface()` instead of `sf::st_centroid()`, so the returned point always lies within the geometry
- `is_municipality()` replaced by `is_present()`, also accepting a `level` argument (internal)
- the vg250 dataset is now stored in its original CRS (EPSG:25832) instead of EPSG:4326
- hence, default `crs` of `get_geometry()`, `get_bbox()` and `get_point()` also changed from `"epsg:4326"` to `"epsg:25832"`

## features

- `get_geometry()` gains a `buffer` argument
- the vg250 object now carries a `version` attribute with the release date
- vg250 data updated to VG250-EW 31.12.2025 release

## enhancements

- `get_bbox()` and `get_geometry()` with `buffer = ...` now buffer in EPSG:25832 instead of EPSG:3034
- `x` must be a non-empty string without missing values; `crs` and `buffer` are checked for missing values
- `crs` must be a full EPSG code of the form `epsg:<4 to 6 digits>`

## bug fixes

- `is_present()` partial matching uses a fixed string, so names with regex special characters no longer cause errors or wrong matches
- `get_*()` filter with the `.data` pronoun (rlang) instead of `get(level)`
