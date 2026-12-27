# This is a table layout demo built on `BlendendPlaygroundPhx.Tiler`.
alias BlendendPlaygroundPhx.Tiler
alias BlendendPalette, as: Palette

width = 1920
height = 820

draw width, height do
  palette =
    Palette.fetch!("fengmo", "tsu_indigo")
    |> Map.get(:colors, [])
    |> Palette.from_hex_list_rgb()

  bg = palette |> Enum.at(1) |> rgb
  ink = palette |> Enum.at(0) |> rgb
  title_color = palette |> Enum.at(2) |> rgb
  subtitle_color = palette |> Enum.at(0) |> rgb
  # grid = alpha(ink, 10)
  # header_bg = scheme |> Enum.at(0)
  # stripe_bg = scheme |> Enum.at(2)
  grid = ink
  header_bg = palette |> Enum.at(2) |> rgb
  stripe_bg = palette |> Enum.at(4) |> rgb

  clear(fill: bg)

  title_font = font("Alegreya Sans", 60.0, "Regular")
  subtitle_font = font("Alegreya Sans", 24.0, "Regular")
  header_font = font("Alegreya Sans", 24.0, "Regular")
  cell_font = font("Maple Mono", 30.0, "Regular")

  text(title_font, width / 2 - 50, 52, "Tables", fill: title_color)
  text(subtitle_font, 40, 78, "Tiler = Band scales for rows + columns", fill: subtitle_color)

  data = [
    ["File name", "Last modified", "Type", "Size"],
    ["a.txt", "3 Months ago", "TXT", "214 KB"],
    ["b.pdf", "1 Months ago", "PDF", "114 KB"],
    ["c.wav", "11 Months ago", "WAV", "21 MB"],
    ["c.wav", "11 Months ago", "WAV", "21 MB"],
    ["a.txt", "3 Months ago", "TXT", "214 KB"],
    ["b.pdf", "1 Months ago", "PDF", "114 KB"],
    ["c.wav", "11 Months ago", "WAV", "21 MB"],
    ["c.wav", "11 Months ago", "WAV", "21 MB"],
    ["a.txt", "3 Months ago", "TXT", "214 KB"],
    ["b.pdf", "1 Months ago", "PDF", "114 KB"],
    ["c.wav", "11 Months ago", "WAV", "21 MB"],
    ["c.wav", "11 Months ago", "WAV", "21 MB"],
    ["a.txt", "3 Months ago", "TXT", "214 KB"],
    ["b.pdf", "1 Months ago", "PDF", "114 KB"],
    ["c.wav", "11 Months ago", "WAV", "21 MB"],
    ["c.wav", "11 Months ago", "WAV", "21 MB"]
  ]

  table_x = 40
  table_y = 110
  table_w = width - table_x * 2
  table_h = height - table_y - 60

  tiler =
    Tiler.table(data, {table_x, table_y, table_w, table_h})

  row_h = tiler.cell_h
  pad_x = 14
  pad_y = 30

  for row <- tiler.rows do
    y = Scale.map(tiler.y_scale, row)

    if row == 0 do
      rect(table_x + 1, y, table_w - 2, row_h, fill: header_bg)
    end

    if row > 0 and rem(row, 2) == 1 do
      rect(table_x + 1, y, table_w - 2, row_h, fill: stripe_bg)
    end

    line(table_x, y, table_x + table_w, y, stroke: grid, stroke_width: 1.0)
  end

  for col <- tiler.cols do
    x = Scale.map(tiler.x_scale, col)
    line(x, table_y, x, table_y + table_h, stroke: grid, stroke_width: 4.0)
  end

  line(table_x, table_y + table_h, table_x + table_w, table_y + table_h,
    stroke: grid,
    stroke_width: 4.0
  )

  line(table_x + table_w, table_y, table_x + table_w, table_y + table_h,
    stroke: grid,
    stroke_width: 4.0
  )

  for row <- tiler.rows do
    for col <- tiler.cols do
      value = Tiler.value(tiler, row, col, "")
      rect = Tiler.cell!(tiler, row, col)
      inner = Tiler.inset(rect, {pad_x, pad_y})

      text_font = if row == 0, do: header_font, else: cell_font
      fill = ink
      text(text_font, inner.x, inner.y + inner.h * 0.72, to_string(value), fill: fill)
    end
  end
end
