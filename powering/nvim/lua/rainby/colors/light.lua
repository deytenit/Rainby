-- SPDX-License-Identifier: Apache-2.0
-- Derived from tokyonight.nvim (Copyright Folke Lemaitre, https://github.com/folke/tokyonight.nvim).
-- Color values from the Rainby palette (Copyright Vladimir Eremin, CC-BY-4.0).
-- Modified for Rainby: warm, paper-native hue-shifted light palette (orange-led functions &
-- constructors, crimson keywords, slate-teal types, ochre properties, indigo operators,
-- royal-blue constants, olive strings) unified in OKLab L ≈ 0.45–0.54 with soft charcoal ink.

local p = require("rainby.palette")

---@type rainby.Palette
return {
  bg = p.neutral[50],
  bg_dark = p.neutral[100],
  bg_dark1 = p.neutral[200],
  bg_highlight = p.neutral[200],
  bg_visual = p.orange[200], -- #fed29e warm apricot selection (CR ~7.7 with #3d3d3d ink)
  bg_search = p.yellow[200],
  black = p.neutral[50],
  white = p.neutral[50],
  border = p.neutral[300],
  border_highlight = p.orange[800], -- warm burnt-orange accent border

  -- Soft graphite paper ink & quiet UI/boilerplate neutrals
  fg = p.neutral[900], -- #3d3d3d L=0.360 C=0.000 CR=10.05 (calm charcoal paper ink)
  fg_dark = p.neutral[700], -- #4f4f4f L=0.428 C=0.000 CR=7.58 (UI secondary text)
  operator = p.neutral[600], -- #5d5d5d L=0.478 C=0.000 CR=6.09 (operators, brackets, delimiters)
  tag_delimiter = p.neutral[500], -- #737373 L=0.556 C=0.000 CR=4.39 (HTML/XML `<`, `>`, `</`, `/>`)
  keyword_import = p.red[700], -- #b8322a L=0.522 C=0.172 CR=5.51 (export/import: softer crimson above comments, quieter than const)
  fg_gutter = p.neutral[300],
  dark3 = p.neutral[300], -- #b0b0b0 L=0.757 C=0.000 CR=2.01 (LspInlayHint, dimmest)
  dark5 = p.neutral[500],
  comment = p.neutral[400], -- #888888 L=0.627 C=0.000 CR=3.28 (comments)
  terminal_black = p.neutral[400],

  -- Warm hue-shifted paper palette (OKLab L = 0.447–0.542, CR 4.52–7.53 vs #f6f6f6)
  -- Semantic slot names match Rainby highlight groups; hues are shifted warm along the Rainby wheel:
  fn = p.orange[700], -- #b34b00 L=0.542 C=0.152 CR=4.95 (function & method names -> warm orange)
  blue = p.orange[800], -- #91390b L=0.461 C=0.130 CR=6.95 (constructors Set/Map & UI accent -> burnt orange)
  purple = p.red[800], -- #952625 L=0.447 C=0.147 CR=7.53 (const, enum, interface, control keywords -> deep crimson)
  magenta = p.red[800], -- #952625 L=0.447 C=0.147 CR=7.53 (statements, function keywords -> deep crimson)
  yellow = p.cyan[700], -- #17657c L=0.472 C=0.080 CR=6.09 (types, interfaces, enums -> deep slate teal)
  blue1 = p.cyan[700], -- #17657c L=0.472 C=0.080 CR=6.09 (types -> deep slate teal)
  blue2 = p.cyan[600], -- #167b94 L=0.541 C=0.093 CR=4.52 (builtin types italic: Error, number, string -> cerulean teal)
  green = p.green[700], -- #4e6c24 L=0.492 C=0.105 CR=5.56 (strings -> forest olive green)
  cyan = p.yellow[800], -- #714e16 L=0.452 C=0.084 CR=6.93 (properties, fields, HTML attrs -> warm ochre gold)
  green1 = p.yellow[800], -- #714e16 L=0.452 C=0.084 CR=6.93 (properties, fields -> warm ochre gold)
  orange = p.blue[700], -- #284dcd L=0.480 C=0.202 CR=6.41 (constants, numbers, null -> royal blue)
  red = p.violet[700], -- #5e41bf L=0.482 C=0.187 CR=6.51 (`new`, `instanceof`, HTML tags, params -> indigo violet)

  -- Auxiliary accents
  blue0 = p.orange[200], -- warm selection / subtle accent fill
  blue5 = p.neutral[600], -- neutral operators & delimiters
  blue6 = p.cyan[900], -- regexes
  blue7 = p.blue[300], -- diff text accent
  cyan_bright = p.yellow[700], -- #906919 L=0.547 CR=4.60 (RainbowDelimiterCyan, distinct from yellow.800 attrs)
  green2 = p.cyan[600],
  teal = p.cyan[700],
  magenta2 = p.red[700], -- jump labels, selection accents
  red1 = p.red[800],

  -- Intuitive semantic hues for diagnostics & comment tags
  error = p.red[800], -- Red (H=26°, L=0.447, CR=7.53) — FIXME / errors
  warning = p.orange[800], -- Orange (H=43°, L=0.461, CR=6.95) — WARN / HACK
  info = p.blue[700], -- Blue (H=266°, L=0.480, CR=6.41) — TODO / info
  hint = p.green[700], -- Green (H=129°, L=0.492, CR=5.56) — NOTE / hints
  todo = p.blue[700], -- Blue (matches info / TODO)

  -- Calm tinted comment-tag badges (soft pastel fills + deep ink)
  todo_tags = {
    fix = { fg = p.red[800], bg = p.red[100] },
    todo = { fg = p.blue[700], bg = p.blue[100] },
    note = { fg = p.green[700], bg = p.green[100] },
    hack = { fg = p.orange[800], bg = p.orange[100] },
    warn = { fg = p.yellow[800], bg = p.yellow[100] },
    perf = { fg = p.violet[700], bg = p.violet[100] },
    test = { fg = p.cyan[700], bg = p.cyan[100] },
  },

  git = {
    add = p.green[700],
    change = p.blue[700],
    delete = p.red[800],
    ignore = p.neutral[400],
  },

  diff = {
    add = p.green[100],
    delete = p.red[100],
    change = p.blue[100],
    text = p.blue[200],
  },

  -- Matches Rainby Ghostty light ANSI palette
  terminal = {
    black = p.neutral[900],
    black_bright = p.neutral[800],
    red = p.red[800],
    red_bright = p.red[600],
    green = p.green[800],
    green_bright = p.green[600],
    yellow = p.yellow[800],
    yellow_bright = p.yellow[600],
    blue = p.blue[800],
    blue_bright = p.blue[600],
    magenta = p.violet[800],
    magenta_bright = p.violet[600],
    cyan = p.cyan[800],
    cyan_bright = p.cyan[600],
    white = p.neutral[300],
    white_bright = p.neutral[200],
  },
}
