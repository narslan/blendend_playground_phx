size = 512
pad = 36
inner = size - pad * 2
corner_radius = 64

seal_red = rgb(185, 28, 28,202)    
paper_ink = rgb(10, 8, 5, 230)    

draw size, size do
  # Transparent outer background so circular/square crops look clean everywhere
  clear(fill: rgb(0, 0, 0, 0))

  # 1. Vermilion seal stamp body (阳文 / relief stamp style)
  round_rect(pad, pad, inner, inner, corner_radius, corner_radius, fill: seal_red)

  # 2. Subtle inner carved border line
  inset = 18
  round_rect(
    pad + inset,
    pad + inset,
    inner - inset * 2,
    inner - inset * 2,
    corner_radius - 12,
    corner_radius - 12,
    stroke: paper_ink,
    stroke_width: 6,
    fill: nil
  )

  # 3. Centered Oracle Bone 凤 glyph
  f = font("Chine", 310, "Culture Jiaguwen")

  glyph_w =
    case Blendend.Text.metrics(f, "凤") do
      {:ok, %{"advance_x" => adv}} when adv > 0 -> adv
      _ -> 260.0
    end

  x = (size - glyph_w) / 2.0
  y = size * 0.72

  text(f, x, y, "凤", fill: paper_ink)
end