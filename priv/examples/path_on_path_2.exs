alias Blendend.{Path, PathOnPath}
alias Blendend.Text.{Font, GlyphBuffer, GlyphRun}
alias BlendendPlaygroundPhx.BlendendText

# Helper: turns any string + font into a vector Path
outline_text = fn font, str ->
  gb = GlyphBuffer.new!(str)
  Font.shape!(font, gb)
  run = GlyphRun.new!(gb)
  p = path()
  :ok = Font.glyph_run_outlines(font, run, matrix(), p)
  p
end
 title_fonts = BlendendText.font_pair(34.0, latin_family: "Alegreya", latin_style: "Italic")
 mixed_fonts = BlendendText.font_pair(42.0, latin_family: "Alegreya", latin_style: "Italic")

draw 1400, 1250 do
  clear(fill: rgb(250, 248, 245))

  # Load fonts from your priv/ folders
  title_font = load_font("priv/latin_fonts/Alegreya-Italic.otf", 34.0)
  label_font = load_font("priv/latin_fonts/MapleMono-Regular.otf", 19.0)
  latin_font = load_font("priv/latin_fonts/Alegreya-Italic.otf", 54.0)
  seal_font  = load_font("priv/han_fonts/chongxi_seal.otf", 58.0)

  ink    = rgb(30, 41, 59)
  muted  = rgb(100, 116, 139)
  accent = rgb(185, 28, 28)
  blue   = rgb(29, 78, 216)
  grid_c = rgb(203, 213, 225)

  # =========================================================================
  # PANEL 1: Coordinate Grid Distortion — Flat (x, y) -> Curvilinear (s, n)
  # =========================================================================
  text(title_font, 60, 65, "1. Coordinate Space: Flat (x, y)  →  Arc-Length & Left-Normal (s, n)", fill: ink)

  # Build a flat Cartesian grid with baseline (y = 0) and normal ticks (y = -40..+40)
  flat_grid =
    path do
      # Vertical lines every 40px (arc-length ticks s = 0, 40, 80, ... 440)
      for x <- 0..440//40 do
        move_to(x, -45)
        line_to(x, 45)
      end

      # Horizontal normal offset lines (n = -40, -20, +20, +40)
      for y <- [-40, -20, 20, 40] do
        move_to(0, y)
        line_to(440, y)
      end
    end

  # Baseline (y = 0) highlighted separately
  flat_baseline =
    path do
      move_to(0, 0)
      line_to(440, 0)
    end

  # Left-side: Show the flat source grid
  translate 70, 180 do
    stroke_path(flat_grid, stroke: grid_c, stroke_width: 1.5)
    stroke_path(flat_baseline, stroke: accent, stroke_width: 2.5)
    text(label_font, 0, -60, "Source (x, y): X = arc distance, Y = normal offset", fill: muted)
    text(label_font, 450, -32, "y = -40 (above)", fill: blue)
    text(label_font, 450, 5,   "y = 0   (spine)", fill: accent)
    text(label_font, 450, 42,  "y = +40 (below)", fill: muted)
  end

  # Right-side: Warp that exact grid onto a wave spine!
  wave_spine =
    path do
      move_to(780, 195)
      cubic_to(930, 85, 1130, 305, 1300, 175)
    end

  wave_pop = PathOnPath.new!(wave_spine, tolerance: 0.25)

  warped_grid = path() |> PathOnPath.apply!(wave_pop, flat_grid)
  warped_top  = path() |> PathOnPath.apply!(wave_pop, path do move_to(0, -40); line_to(440, -40) end)

  stroke_path(warped_grid, stroke: grid_c, stroke_width: 1.5)
  stroke_path(warped_top, stroke: blue, stroke_width: 1.5, dash_array: [5.0, 5.0])
  stroke_path(wave_spine, stroke: accent, stroke_width: 2.5)
  text(label_font, 780, 110, "Warped (s, n): verticals stay perpendicular to spine!", fill: muted)

  # =========================================================================
  # PANEL 2: Sharp Corners — Default Circular Arc Joins vs [:flat_corners]
  # =========================================================================
  text(title_font, 60, 390, "2. Sharp Spine Vertices: Default Arc Joins  vs  flags: [:flat_corners]", fill: ink)

  hello_outlines = outline_text.(latin_font, "Hello Blend2D")

  zigzag_left =
    path do
      move_to(80, 580)
      line_to(320, 450)
      line_to(580, 580)
    end

  zigzag_right =
    path do
      move_to(740, 580)
      line_to(980, 450)
      line_to(1240, 580)
    end

  pop_round = PathOnPath.new!(zigzag_left)
  pop_flat  = PathOnPath.new!(zigzag_right)

  text_round = path() |> PathOnPath.apply!(pop_round, hello_outlines, origin: {35.0, -8.0})
  text_flat  = path() |> PathOnPath.apply!(pop_flat, hello_outlines, origin: {35.0, -8.0}, flags: [:flat_corners])

  stroke_path(zigzag_left, stroke: accent, stroke_width: 1.5, dash_array: [6.0, 6.0])
  fill_path(text_round, fill: ink)
  text(label_font, 80, 625, "flags: []  (circular arc join at vertex)", fill: muted)

  stroke_path(zigzag_right, stroke: accent, stroke_width: 1.5, dash_array: [6.0, 6.0])
  fill_path(text_flat, fill: ink)
  text(label_font, 740, 625, "flags: [:flat_corners]  (straight bevel join)", fill: muted)

  # =========================================================================
  # PANEL 3: Endpoints & Xiaozhuan (小篆) Seal Ring — Default vs [:clip_source]
  # =========================================================================
 # text(title_font, 60, 720, "3. Endpoints & Circular Seal (小篆): Tangent Extension  vs  [:clip_source]", fill: ink)
 BlendendText.draw_text(
    title_fonts,
    60,
    720,
    "3. Endpoints & Circular Seal (小篆): Tangent Extension vs [:clip_source]",
    fill: ink
  )
  # Short spine on left to demonstrate endpoint extension vs clipping
  short_spine_a =
    path do
      move_to(100, 900)
      quad_to(260, 810, 420, 900)
    end

  short_spine_b =
    path do
      move_to(100, 1080)
      quad_to(260, 990, 420, 1080)
    end

  seal_phrase = outline_text.(seal_font, "鳳墨金石文字")

  pop_ext  = PathOnPath.new!(short_spine_a)
  pop_clip = PathOnPath.new!(short_spine_b)

  # Start at origin x = -40 (before spine start) and extend past spine end
  warped_ext  = path() |> PathOnPath.apply!(pop_ext, seal_phrase, origin: {-30.0, -8.0})
  warped_clip = path() |> PathOnPath.apply!(pop_clip, seal_phrase, origin: {-30.0, -8.0}, flags: [:clip_source])

  stroke_path(short_spine_a, stroke: accent, stroke_width: 2.0, dash_array: [6.0, 6.0])
  fill_path(warped_ext, fill: ink)
  text(label_font, 100, 945, "flags: []  (extends infinitely along end tangents)", fill: muted)

  stroke_path(short_spine_b, stroke: accent, stroke_width: 2.0, dash_array: [6.0, 6.0])
  fill_path(warped_clip, fill: accent)
  text(label_font, 100, 1125, "flags: [:clip_source]  (cuts cleanly at spine start & end)", fill: muted)

  # Right side: Circular Seal Stamp (印章) using Xiaozhuan (小篆)
  cx = 1040.0
  cy = 960.0
  r  = 155.0

  # Outer & inner seal rings
  circle(cx, cy, r + 42.0, stroke: accent, stroke_width: 5.0)
  circle(cx, cy, r - 28.0, stroke: accent, stroke_width: 2.0)

  # Full circular spine starting at top (-pi/2) going clockwise (2*pi)
  ring_spine =
    path do
      add_arc(cx, cy, r, r, -:math.pi() / 2.0, 2.0 * :math.pi())
    end

  ring_pop = PathOnPath.new!(ring_spine, tolerance: 0.2)
  ring_glyphs = outline_text.(seal_font, "鳳墨篆刻藝術印章")

  warped_ring =
    path()
    |> PathOnPath.apply!(ring_pop, ring_glyphs, origin: {28.0, 18.0}, flags: [:clip_source])

  stroke_path(ring_spine, stroke: grid_c, stroke_width: 1.0, dash_array: [4.0, 4.0])
  fill_path(warped_ring, fill: accent)
 BlendendText.draw_text(
    title_fonts,
    805,
    1190,
    "Circular Xiaozhuan (小篆) Seal Stamp",
    fill: ink
  )
end
