# Dump font and text metrics.

alias Blendend.Text.{Face, Font, GlyphBuffer, GlyphRun}
# A4 Size
width = 1500
height = 1500

draw width, height do
  font_bold = font("Cwtexqkai", 120.0, "Bold")
 # font_debug = font("Maplemono", 52.0)
    canvas = Blendend.Draw.get_canvas()

  fm = Font.metrics!(font_bold)
  #DebugLayout.log_font_metrics(fm, font_debug)
  #canvas = Blendend.Draw.get_canvas()
  text = """
 道可道，非常道。
名可名，非常名。
無名天地之始；有名萬物之母。
故常無欲，以觀其妙；
常有欲，以觀其徼。
此兩者，同出而異名，
同謂之玄。玄之又玄，
衆妙之門。
  """
 lines = String.split(text, "\n", trim: true)
 num_lines = length(lines)
 {w, h} = {width , height }
 start_y = (h - num_lines * fm["size"] + fm["ascent"]) / 2.0

 line_height = fm["ascent"] + fm["descent"] + fm["line_gap"]
 
# MultilineLayout.schreib(canvas, font_bold, fm, text)

line_color = rgb(31, 211, 5)
text_color = rgb(131, 211, 85)

    Enum.reduce(lines, {0, start_y}, fn line, {counter, y} ->
      gb =
        GlyphBuffer.new!()
        |> GlyphBuffer.set_utf8_text!(line)
        |> Font.shape!(font_bold)

      gr = Blendend.Text.GlyphRun.new!(gb)

      tm = Font.get_text_metrics!(font_bold, gb)
    IO.inspect(tm, label: "once")     

      #DebugLayout.log_text_metrics(tm, font_bold)
      x = (w - (tm["bbox_x1"] - tm["bbox_x0"])) / 2.0

      run = GlyphRun.fill!(canvas, font_bold, x, y, gr, fill: text_color)
       tm = Font.get_text_metrics!(font_bold, gb)
    IO.inspect(tm, label: "sonra")     
      line(0, y - line_height, width , y - line_height, stroke: line_color)
      line(0, y , width , y , stroke: line_color)
      { counter + 1, y + line_height}
    end)
end
