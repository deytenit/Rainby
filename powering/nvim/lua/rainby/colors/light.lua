-- SPDX-License-Identifier: Apache-2.0
-- Derived from tokyonight.nvim (Copyright Folke Lemaitre, https://github.com/folke/tokyonight.nvim).
-- Color values from the Rainby palette (Copyright Vladimir Eremin, CC-BY-4.0).
-- Modified for Rainby: warm, paper-native hue-shifted light palette (orange-led functions &
-- constructors, crimson keywords, slate-teal types, ochre properties, indigo operators,
-- royal-blue constants, olive strings) unified in OKLab L ≈ 0.47–0.56 with soft charcoal ink.

local p = require("rainby.palette")

---@type rainby.Palette
return {
  bg = p.neutral[50],
  bg_dark = p.neutral[100],
  bg_dark1 = p.neutral[200],
  bg_highlight = p.neutral[200],
  bg_visual = p.orange[200], -- #fedbaa warm apricot selection (CR ~8.3 with #3d3d3d ink)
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
  keyword_import = p.red[700], -- #be3617 L=0.535 C=0.178 CR=5.21 (export/import: softer crimson above comments, quieter than const)
  fg_gutter = p.neutral[300],
  dark3 = p.neutral[300], -- #b0b0b0 L=0.757 C=0.000 CR=2.01 (LspInlayHint, dimmest)
  dark5 = p.neutral[500],
  comment = p.neutral[400], -- #888888 L=0.627 C=0.000 CR=3.28 (comments)
  terminal_black = p.neutral[400],

  -- Warm hue-shifted paper palette (OKLab L = 0.469–0.565, CR 4.37–7.02 vs #f6f6f6)
  -- Semantic slot names match Rainby highlight groups; hues are shifted warm along the Rainby wheel:
  fn = p.orange[700], -- #c24a0c L=0.565 C=0.166 CR=4.54 (function & method names -> warm orange)
  blue = p.orange[800], -- #9a3b12 L=0.479 C=0.137 CR=6.46 (constructors Set/Map & UI accent -> burnt orange)
  purple = p.red[800], -- #9d3017 L=0.471 C=0.149 CR=6.77 (const, enum, interface, control keywords -> deep crimson)
  magenta = p.red[800], -- #9d3017 L=0.471 C=0.149 CR=6.77 (statements, function keywords -> deep crimson)
  yellow = p.cyan[700], -- #24657a L=0.475 C=0.073 CR=6.04 (types, interfaces, enums -> deep slate teal)
  blue1 = p.cyan[700], -- #24657a L=0.475 C=0.073 CR=6.04 (types -> deep slate teal)
  blue2 = p.cyan[600], -- #257d95 L=0.549 C=0.088 CR=4.37 (builtin types italic: Error, number, string -> cerulean teal)
  green = p.green[700], -- #546b20 L=0.493 C=0.104 CR=5.55 (strings -> forest olive green)
  cyan = p.yellow[800], -- #85550e L=0.492 C=0.101 CR=5.88 (properties, fields, HTML attrs -> warm ochre gold)
  green1 = p.yellow[800], -- #85550e L=0.492 C=0.101 CR=5.88 (properties, fields -> warm ochre gold)
  orange = p.blue[700], -- #1c44d9 L=0.472 C=0.230 CR=6.75 (constants, numbers, null -> royal blue)
  red = p.violet[700], -- #5435cd L=0.469 C=0.218 CR=7.02 (`new`, `instanceof`, HTML tags, params -> indigo violet)

  -- Auxiliary accents
  blue0 = p.orange[200], -- warm selection / subtle accent fill
  blue5 = p.neutral[600], -- neutral operators & delimiters
  blue6 = p.cyan[900], -- regexes
  blue7 = p.blue[300], -- diff text accent
  cyan_bright = p.yellow[700], -- #a16c07 L=0.573 CR=4.17 (RainbowDelimiterCyan, distinct from yellow.800 attrs)
  green2 = p.cyan[600],
  teal = p.cyan[700],
  magenta2 = p.red[700], -- jump labels, selection accents
  red1 = p.red[800],

  -- Intuitive semantic hues for diagnostics & comment tags
  error = p.red[800], -- Red (H=34°, L=0.471, CR=6.77) — FIXME / errors
  warning = p.orange[800], -- Orange (H=41°, L=0.479, CR=6.46) — WARN / HACK
  info = p.blue[700], -- Blue (H=266°, L=0.472, CR=6.75) — TODO / info
  hint = p.green[700], -- Green (H=125°, L=0.493, CR=5.55) — NOTE / hints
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
