# This is a table layout demo built on `BlendendPlaygroundPhx.Tiler`.
alias BlendendPlaygroundPhx.Tiler
alias Blendend.Path
width = 800
height = 800

draw width, height do
  scheme = palette("artists.Demuth")

  bg = scheme |> palette_at(1)
  ink = scheme |> palette_at(4)
  title_color = scheme |> palette_at(4)
  subtitle_color = scheme |> palette_at(4)
  # grid = alpha(ink, 10)
  grid = ink
  clear(fill: bg)
  mono = font("MapleMono", 40.0, "Thin")
  # lxgw = font("Lxgwwenkaimonotc", 40.0, "Bold")
  # fandol = font("Fandolkai", 40.0, "Bold") 
  text(mono, width / 2 - 50, 52, "Tables", fill: title_color)
  # text(lxgw, 40, 300, "会意。从佶亼( jí)。本义:现在", fill: subtitle_color)
  # text(fandol, 40, 500, "会意。从佶亼( jí)。本义:现在", fill: subtitle_color)

  line(0, 100, 20, 90,
    stroke: grid,
    stroke_width: 4.0
  )

  p =
    path do
      move_to(323, 706)
    end

  Path.quad_to!(p, 325, 699, 328, 694)
  Path.quad_to!(p, 334, 686, 367, 671)
  Path.quad_to!(p, 474, 619, 574, 561)
  Path.quad_to!(p, 600, 545, 617, 543)
  Path.quad_to!(p, 627, 545, 631, 559)
  Path.quad_to!(p, 641, 576, 613, 621)
  Path.quad_to!(p, 575, 684, 334, 717)
  Path.quad_to!(p, 321, 719, 323, 706)
  stroke_path(p)

  p2 =
    path do
      move_to(312, 541)
    end

  Path.quad_to!(p2, 314, 535, 316, 531)
  Path.quad_to!(p2, 320, 524, 347, 512)
  Path.quad_to!(p2, 455, 461, 563, 397)
  Path.quad_to!(p2, 588, 380, 606, 380)
  Path.quad_to!(p2, 615, 382, 619, 396)
  Path.quad_to!(p2, 629, 414, 602, 457)
  Path.quad_to!(p2, 564, 519, 321, 554)
  Path.quad_to!(p2, 320, 555, 319, 555)
  Path.quad_to!(p2, 310, 555, 312, 541)
  stroke_path(p2)
  circle(336, 704, 2)
  circle(450, 666, 2)
  circle(554, 620, 2)
  circle(587, 595, 2)
  circle(614, 558, 2)
  circle(317, 548, 2)

  circle(347, 531, 2)
  circle(455, 496, 2)
  circle(543, 456, 2)
  circle(578, 430, 2)
  circle(602, 395, 2)
end
