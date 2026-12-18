# LAN of DOOM The Hidden: Source Maps

Custom maps for The Hidden: Source, sourced from GameBanana and [GHSI](https://github.com/GeeTwentyFive/GHSI) V12 (`HiddenServer.zip`, 2026-11-26), and packaged as a Bazel module.

Information about the author and source of each map can be found in the `README.md` file in its subdirectory.

## Structure

Each map has all of its data files organized into a `gamedir`-rooted top-level folder (e.g. `hdn_castle_b4/maps/hdn_castle_b4.bsp`).

## Bazel Usage

Add `hiddensource_maps` to `MODULE.bazel`:

```starlark
bazel_dep(name = "hiddensource_maps", version = "0.1.0")
git_override(
    module_name = "hiddensource_maps",
    commit = "<commit>",
    remote = "https://github.com/lanofdoom/hiddensource-maps.git",
)
```

Then reference `@hiddensource_maps//:all_maps` in `image_layer` or `mapcycle_file` — it flattens every map directory into a single gamedir-rooted tree (`maps/...`) with zero-copy symlinks, excluding per-map `README.md` and `LICENSE` files.
