## [0.3.0]

### Added

- **Script-Aware Text & `PathOnPath` Helper (`BlendendPlaygroundPhx.BlendendText`)**: Added `BlendendText` with `BlendendFont` resolution, graceful local font fallbacks, `outline_text/2`, and `draw_text_on_path/4` for bending mixed Han/Latin typography along `Blendend.PathOnPath` spines.
- **`PathOnPath` Interactive Presets**: Added `path_on_path_explainer` (demonstrating `(s, n)` coordinate grid deformation, `:flat_corners`, and `:clip_source`) and `xiaozhuan_circular_seal` presets, and auto-aliased `Path`, `PathOnPath`, and `BlendendText` in the playground evaluator.
- **Font Setup Documentation**: Updated `.gitignore` to exclude large optional CJK font packs under `priv/han_fonts/` and documented `BlendendFont` / system font configuration in `README.md`.
