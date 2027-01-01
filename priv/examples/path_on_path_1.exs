alias Blendend.{Canvas, Path, PathOnPath}
alias Blendend.Style.Color
alias Blendend.Text.{Font, GlyphBuffer, GlyphRun}
alias Blendend.Canvas.Stroke
alias Blendend.Canvas.Fill
draw 1800, 1800  do
# 1. Load a font face & shape text into a GlyphRun
font = BlendendFont.font("Alegreya", 142.0)
text = "Blend2D · BLPathOnPath · Curved Typography"

gb =
  GlyphBuffer.new!("Hello")
 Font.shape!(font, gb)
glyph_run = GlyphRun.new!(gb)
m = Blendend.Matrix2D.identity!()

# 2. Extract vector outlines of the shaped GlyphRun into a source Path
src_text_path = Path.new!()
:ok = Font.glyph_run_outlines(font, glyph_run, m, src_text_path)

# 3. Build Spine A: A smooth cubic Bezier wave
wave_spine =
  Path.new!()
  |> Path.move_to!(260.0, 210.0)
  |> Path.cubic_to!(240.0, 90.0, 460.0, 330.0, 660.0, 190.0)

wave_pop = PathOnPath.new!(wave_spine, tolerance: 0.25)

warped_wave_text =
  Path.new!()
  |> PathOnPath.apply!(wave_pop, src_text_path,
    origin: {20.0, -10.0},
    flags: []
  )

# 4. Build Spine B: A circular arc (upper semicircle)
arc_spine =
  Path.new!()
  |> Path.add_arc!(360.0, 480.0, 170.0, 170.0, :math.pi(), :math.pi())

arc_pop = PathOnPath.new!(arc_spine, tolerance: 0.25)

warped_arc_text =
  Path.new!()
  |> PathOnPath.apply!(arc_pop, src_text_path,
    origin: {35.0, -8.0},
    flags: [:clip_source]
  )

# 5. Render spines (dashed guide lines) + warped glyph outlines onto a Canvas
clear(fill: rgb(250, 248, 245))

# Draw subtle guide spines
guide_color = rgb(215, 38, 56, 110)
stroke_path(wave_spine, stroke: guide_color, width: 1.5, dash_array: [6.0, 6.0])
stroke_path(arc_spine, stroke: guide_color, width: 1.5, dash_array: [6.0, 6.0])

# Fill the warped text paths
ink_color = Color.rgb!(30, 41, 59)
accent_ink = Color.rgb!(185, 28, 28)

fill_path(warped_wave_text, fill: ink_color)
fill_path(warped_arc_text, fill: accent_ink)

end