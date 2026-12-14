alias BlendendPlaygroundPhx.BlendendText

width = 1200
height = 360

# Xuan paper & ink palette (matches your app.css tokens)
bg_paper    = rgb(10, 10, 20)   # #faf8f5
border_warm = rgb(230, 226, 218)   # #e6e2da
seal_red    = rgb(185, 28, 28)     # #b91c1c
ink_primary = rgb(228, 225, 223)      # #1c1917
ink_muted   = rgb(240, 243, 228, 140)   # #78716c
ghost_ink   = rgb(228, 225, 223, 68) # Subtle background script watermark

# Seal stamp geometry (left side)
seal_size = 216
seal_x = 76
seal_y = div(height - seal_size, 2)
seal_r = 30

# Fonts via your cached BlendendText helpers
title_fonts    = BlendendText.font_pair(68, latin_style: "Regular")
subtitle_fonts = BlendendText.font_pair(24, latin_style: "Regular")
tag_fonts      = BlendendText.font_pair(18, latin_style: "Regular")
ancient        = BlendendText.fonts_ancient(148)

  draw width, height do
    # 1. Xuan paper card background + subtle frame
    clear(fill: bg_paper)
  round_rect(seal_x, seal_y, seal_size, seal_size, seal_r, seal_r, fill: seal_red)
    # 2. Subtle paleography watermark on the far right (Oracle -> Bronze -> Seal)
    text(ancient.oracle.font, 895, 165, "凤", fill: ghost_ink)
    text(ancient.bronze.font, 1020, 165, "凤", fill: ghost_ink)
    text(ancient.seal.font, 955, 295, "凤", fill: ghost_ink)

    # 3. Vermilion seal stamp (印章) on the left
    round_rect(seal_x, seal_y, seal_size, seal_size, seal_r, seal_r, fill: seal_red)

    inset = 10
    round_rect(
      seal_x + inset,
      seal_y + inset,
      seal_size - inset * 2,
      seal_size - inset * 2,
      seal_r - 6,
      seal_r - 6,
      stroke: bg_paper,
      stroke_width: 3.5,
      fill: nil
    )

    oracle_seal_font = ancient.oracle.font

    glyph_w =
      case Blendend.Text.metrics(oracle_seal_font, "凤") do
        {:ok, %{"advance_x" => adv}} when adv > 0 -> adv
        _ -> 145.0
      end

    gx = seal_x + (seal_size - glyph_w) / 2.0
    gy = seal_y + seal_size * 0.74
    text(oracle_seal_font, gx, gy, "凤", fill: bg_paper)

    # 4. Main Title: "Fèngmò 凤墨"
    text_x = seal_x + seal_size + 48
    BlendendText.draw_text(title_fonts, text_x, 148, "Fèngmò ", fill: ink_primary)

    prefix_w = BlendendText.measure_width(title_fonts, "Fèngmò ")
    BlendendText.draw_text(title_fonts, text_x + prefix_w, 148, "凤墨", fill: seal_red)

    # 5. Subtitle & Tech Stack Pill Line
    BlendendText.draw_text(
      subtitle_fonts,
      text_x,
      204,
      "Offline Mandarin character strokes & Dictionary",
      fill: ink_primary
    )

    BlendendText.draw_text(
      tag_fonts,
      text_x,
      254,
      "Elixir  •  Phoenix  •  Blend2D (blendend)  •  CC-Cedit • Makemeahanzi",
      fill: ink_muted
    )
  end

