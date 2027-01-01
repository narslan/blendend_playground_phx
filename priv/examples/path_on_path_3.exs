# ==============================================================================
# Circular Xiaozhuan (小篆) Seal Stamp (印章)
# ==============================================================================
# Note: Ancient Seal fonts map glyphs to Traditional Unicode code points
# ("鳳墨篆刻藝術印章" rather than Simplified "凤墨篆刻艺术印章").
# ==============================================================================

seal_fonts  = BlendendText.font_pair(54.0, han_family: "Culture Xiaozhuan")
label_fonts = BlendendText.font_pair(18.0, latin_family: "Maple Mono", latin_style: "Regular")

seal_red = rgb(185, 28, 28)
paper_bg = rgb(250, 248, 245)
guide_c  = rgb(203, 213, 225)
muted    = rgb(100, 116, 139)

cx = 360.0
cy = 340.0
r  = 165.0

draw 720, 720 do
  clear(fill: paper_bg)

  # Outer thick border & inner thin border of the stamp
  circle(cx, cy, r + 48.0, stroke: seal_red, stroke_width: 6.0)
  circle(cx, cy, r - 34.0, stroke: seal_red, stroke_width: 2.0)

  # Circular spine starting at 12 o'clock (-pi/2) sweeping full 360° (2*pi)
  ring_spine =
    path do
      add_arc(cx, cy, r, r, -:math.pi() / 2.0, 2.0 * :math.pi())
    end

  ring_pop = PathOnPath.new!(ring_spine, tolerance: 0.2)

  # Subtle dashed guide circle showing the baseline spine
  stroke_path(ring_spine, stroke: guide_c, stroke_width: 1.0, dash_array: [4.0, 4.0])

  # Map the 8 Traditional Xiaozhuan glyphs onto the circular spine
  BlendendText.draw_text_on_path(
    seal_fonts,
    ring_pop,
    "鳳墨篆刻藝術印章",
    origin: {32.0, 18.0},
    flags: [:clip_source],
    fill: seal_red
  )

  # Center seal chop emblem
  BlendendText.draw_text(seal_fonts, cx - 28.0, cy + 20.0, "印", fill: seal_red)
  BlendendText.draw_text(label_fonts, 185, 665, "小篆圓印 · Traditional Xiaozhuan Ring", fill: muted)
end
