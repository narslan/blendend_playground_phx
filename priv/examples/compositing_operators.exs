# Compositing operator demo / mini tutorial.
#
# Each tile draws the same destination (yellow) and source (cyan) into
# isolated full-tile layers so compositing operators match W3C layer semantics.

alias Blendend.{Canvas, Image}
alias Blendend.Canvas.Fill
alias BlendendPlaygroundPhx.Tiler

# ==============================================================================
# 1. Operator Definitions
# ==============================================================================
# Lists all 28 Blend2D compositing and blend modes:
# - Standard Porter-Duff modes (:src_over .. :dst_atop, :xor, :clear, :plus)
# - Separable & non-separable blend modes (:multiply .. :exclusion)

operators = [
  :src_over,
  :src_copy,
  :src_in,
  :src_out,
  :src_atop,
  :dst_over,
  :dst_copy,
  :dst_in,
  :dst_out,
  :dst_atop,
  :difference,
  :multiply,
  :screen,
  :overlay,
  :xor,
  :clear,
  :plus,
  :minus,
  :modulate,
  :darken,
  :lighten,
  :color_dodge,
  :color_burn,
  :linear_burn,
  :pin_light,
  :hard_light,
  :soft_light,
  :exclusion
]

# ==============================================================================
# 2. Canvas & Grid Layout Geometry
# ==============================================================================
# Configures the 6-column tile grid, outer margins, header height, and computes
# total canvas width and height dynamically from the operator count.

cols = 6
rows = Integer.ceil_div(length(operators), cols)

tile_w = 210
tile_h = 210
gap = 18

pad_x = 34
header_h = 88
pad_bottom = 34

grid_inner_w = cols * tile_w + (cols - 1) * gap
grid_inner_h = rows * tile_h + (rows - 1) * gap

grid_w = pad_x * 2 + grid_inner_w
w = grid_w
h = header_h + pad_bottom + grid_inner_h

# ==============================================================================
# 3. Color Palette & Tiler Initialization
# ==============================================================================
# Defines the ink, card border, cyan source, and yellow destination colors,
# and initializes the Tiler grid helper with inner cell spacing.

ink = rgb(10, 10, 35, 180)
stroke_color = rgb(0, 0, 10)
src = rgb(104, 199, 232)
dest = rgb(255, 220, 1)

tiler =
  Tiler.grid(rows, cols, {pad_x, header_h, grid_inner_w, grid_inner_h},
    x_padding_inner: gap / (tile_w + gap),
    y_padding_inner: gap / (tile_h + gap)
  )

draw w, h do
  clear(fill: rgb(250, 250, 252))
  title_font = font("AlegreyaSans", 40.0, "Regular")
  label_font = font("MapleMono", 16.0, "Regular")

  text(title_font, pad_x + 480, 44, "Compositing operators", fill: ink)

  line(pad_x, 78, grid_w - pad_x, 78, stroke: ink, stroke_width: 1.0)

  sample_cell = Tiler.cell!(tiler, 0, 0)
  content_w = trunc(sample_cell.w - 32)
  content_h = trunc(sample_cell.h - 70)
  box_w = content_w * 0.75
  box_h = content_h * 0.75

  # ==============================================================================
  # 4. Main Drawing Pass 
  # ==============================================================================
  # - Clears the main canvas with a white background.
  # - Pre-renders the cyan source layer (`src_img`)
  # - Pre-renders a checkerboard image (`checker_img`) via `Fill.rect_array!/3`

  src_canvas = Canvas.new!(content_w, content_h)
  Canvas.clear!(src_canvas)
  Fill.rect!(src_canvas, content_w - box_w, content_h - box_h, box_w, box_h, fill: src)
  src_img = Image.from_canvas!(src_canvas)

  dst_canvas = Canvas.new!(content_w, content_h)

  # Pre-Render the checkboard 
  checker_size = 10
  light_sq = rgb(242, 243, 245)
  dark_sq = rgb(224, 227, 232)
  checker_canvas = Canvas.new!(content_w, content_h)
  Canvas.clear!(checker_canvas, fill: light_sq)

  dark_rects =
    for cy <- 0..div(content_h - 1, checker_size),
        cx <- 0..div(content_w - 1, checker_size),
        rem(cx + cy, 2) == 1 do
      {
        cx * checker_size * 1.0,
        cy * checker_size * 1.0,
        min(checker_size, content_w - cx * checker_size) * 1.0,
        min(checker_size, content_h - cy * checker_size) * 1.0
      }
    end

  Fill.rect_array!(checker_canvas, dark_rects, fill: dark_sq)
  checker_img = Image.from_canvas!(checker_canvas)

  # ==============================================================================
  # 5. Per-Tile Compositing
  # ==============================================================================
  # For each operator:
  # 1. Draws the rounded card frame and operator label.
  # 2. Resets `dst_canvas` and paints the yellow destination square.
  # 3. Blits the full `src_img` layer onto `dst_canvas` using `comp_op: op`.
  # 4. Blits `checker_img` followed by the `dst_canvas` snapshot onto the main grid.

  for {op, idx} <- Enum.with_index(operators) do
    col = rem(idx, cols)
    row = div(idx, cols)

    cell = Tiler.cell!(tiler, row, col)

    translate cell.x, cell.y do
      round_rect(0, 0, cell.w, cell.h, 18, 18,
        stroke: stroke_color,
        width: 2.0
      )

      op_label = Atom.to_string(op)
      text(label_font, 16, 24, op_label, fill: ink)

      # 1. Reset destination layer and draw the yellow square
      Canvas.clear!(dst_canvas)
      Fill.rect!(dst_canvas, 0, 0, box_w, box_h, fill: dest)

      # 2. Composite the full source image onto the destination layer with `op`
      Canvas.blit_image!(dst_canvas, src_img, 0, 0, comp_op: op)

      # 3. Snapshot the finished tile and blit onto the main Draw canvas
      # Blit pre-rendered checkerboard, then the composited tile result on top
      blit_image(checker_img, 20, 40)
      tile_img = Image.from_canvas!(dst_canvas)
      blit_image(tile_img, 20, 40)
    end
  end
end
