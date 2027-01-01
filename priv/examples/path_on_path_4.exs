# ==============================================================================
# BLPathOnPath Visual Guide
# ==============================================================================
# Maps source (x, y) geometry onto a spine path:
#   - X  -> distance along the spine by arc length (s)
#   - Y  -> perpendicular offset along the spine's left normal (n)
#           (negative Y = above/outside; positive Y = below/inside)
# ==============================================================================

title_fonts = BlendendText.font_pair(32.0, latin_family: "Alegreya", latin_style: "Italic")
label_fonts = BlendendText.font_pair(18.0, latin_family: "Maple Mono", latin_style: "Regular")
body_fonts  = BlendendText.font_pair(48.0, latin_family: "Alegreya", latin_style: "Italic")

ink    = rgb(30, 41, 59)
muted  = rgb(100, 116, 139)
accent = rgb(185, 28, 28)
blue   = rgb(29, 78, 216)
grid_c = rgb(203, 213, 225)

draw 1360, 1080 do
  clear(fill: rgb(250, 248, 245))

  # ----------------------------------------------------------------------------
  # 1. Grid Deformation: Flat (x, y) -> Curvilinear (s, n)
  # ----------------------------------------------------------------------------
  BlendendText.draw_text(
    title_fonts,
    60,
    58,
    "1. Coordinate Mapping: Flat (x, y) → Arc-Length & Left-Normal (s, n)",
    fill: ink
  )

  # Build a flat coordinate grid around baseline y = 0
  flat_grid =
    path do
      for x <- 0..440//40 do
        move_to(x, -45)
        line_to(x, 45)
      end

      for y <- [-40, -20, 20, 40] do
        move_to(0, y)
        line_to(440, y)
      end
    end

  # Left: Flat Cartesian source space
  translate 70, 175 do
    stroke_path(flat_grid, stroke: grid_c, stroke_width: 1.5)
    line(0, 0, 440, 0, stroke: accent, stroke_width: 2.5)
    BlendendText.draw_text(label_fonts, 0, -58, "Source (x, y) before mapping", fill: muted)
    BlendendText.draw_text(label_fonts, 452, -32, "y = -40 (left normal)", fill: blue)
    BlendendText.draw_text(label_fonts, 452, 5, "y = 0   (spine)", fill: accent)
    BlendendText.draw_text(label_fonts, 452, 42, "y = +40 (right side)", fill: muted)
  end

  # Right: Same grid warped onto a cubic Bezier wave
  wave_spine =
    path do
      move_to(760, 190)
      cubic_to(910, 80, 1110, 300, 1280, 170)
    end

  wave_pop = PathOnPath.new!(wave_spine, tolerance: 0.25)

  warped_grid = path() |> PathOnPath.apply!(wave_pop, flat_grid)
  top_edge    = path() |> PathOnPath.apply!(wave_pop, path do move_to(0, -40); line_to(440, -40) end)

  stroke_path(warped_grid, stroke: grid_c, stroke_width: 1.5)
  stroke_path(top_edge, stroke: blue, stroke_width: 1.5, dash_array: [5.0, 5.0])
  stroke_path(wave_spine, stroke: accent, stroke_width: 2.5)
  BlendendText.draw_text(label_fonts, 760, 105, "Warped (s, n): verticals stay perpendicular to curve", fill: muted)

  # ----------------------------------------------------------------------------
  # 2. Sharp Vertices: Circular Arc Joins (default) vs [:flat_corners]
  # ----------------------------------------------------------------------------
  BlendendText.draw_text(
    title_fonts,
    60,
    370,
    "2. Sharp Spine Vertices: Default Arc Joins vs flags: [:flat_corners]",
    fill: ink
  )

  zigzag_left =
    path do
      move_to(80, 560)
      line_to(320, 430)
      line_to(580, 560)
    end

  zigzag_right =
    path do
      move_to(720, 560)
      line_to(960, 430)
      line_to(1220, 560)
    end

  pop_round = PathOnPath.new!(zigzag_left)
  pop_flat  = PathOnPath.new!(zigzag_right)

  stroke_path(zigzag_left, stroke: accent, stroke_width: 1.5, dash_array: [6.0, 6.0])
  BlendendText.draw_text_on_path(body_fonts, pop_round, "凤墨 · Blend2D", origin: {45.0, -8.0}, fill: ink)
  BlendendText.draw_text(label_fonts, 80, 605, "flags: []  (rounded arc join around sharp vertex)", fill: muted)

  stroke_path(zigzag_right, stroke: accent, stroke_width: 1.5, dash_array: [6.0, 6.0])
  BlendendText.draw_text_on_path(body_fonts, pop_flat, "凤墨 · Blend2D",
    origin: {45.0, -8.0},
    flags: [:flat_corners],
    fill: ink
  )
  BlendendText.draw_text(label_fonts, 720, 605, "flags: [:flat_corners]  (straight bevel join)", fill: muted)

  # ----------------------------------------------------------------------------
  # 3. Endpoints: Tangent Extension (default) vs [:clip_source]
  # ----------------------------------------------------------------------------
  BlendendText.draw_text(
    title_fonts,
    60,
    710,
    "3. Spine Endpoints: Tangent Extension vs flags: [:clip_source]",
    fill: ink
  )

  short_left =
    path do
      move_to(120, 910)
      quad_to(320, 810, 520, 910)
    end

  short_right =
    path do
      move_to(760, 910)
      quad_to(960, 810, 1160, 910)
    end

  pop_ext  = PathOnPath.new!(short_left)
  pop_clip = PathOnPath.new!(short_right)

  # origin x = -35 starts before spine start (s = 0) and runs past spine end
  stroke_path(short_left, stroke: accent, stroke_width: 2.0, dash_array: [6.0, 6.0])
  BlendendText.draw_text_on_path(body_fonts, pop_ext, "凤墨金石 · Curved Text", origin: {-35.0, -8.0}, fill: ink)
  BlendendText.draw_text(label_fonts, 120, 965, "flags: []  (extends infinitely along start/end tangents)", fill: muted)

  stroke_path(short_right, stroke: accent, stroke_width: 2.0, dash_array: [6.0, 6.0])
  BlendendText.draw_text_on_path(body_fonts, pop_clip, "凤墨金石 · Curved Text",
    origin: {-35.0, -8.0},
    flags: [:clip_source],
    fill: accent
  )
  BlendendText.draw_text(label_fonts, 760, 965, "flags: [:clip_source]  (cuts cleanly at spine endpoints)", fill: muted)
end
