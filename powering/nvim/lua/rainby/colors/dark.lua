-- SPDX-License-Identifier: Apache-2.0
-- Derived from tokyonight.nvim (Copyright Folke Lemaitre, https://github.com/folke/tokyonight.nvim).
-- Color values from the Rainby palette (Copyright Vladimir Eremin, CC-BY-4.0).
-- Modified for Rainby: mapped all dark semantic tokens strictly to Rainby palette shades,
-- organized in a monotonic OKLab saturation-by-importance hierarchy (center = highest priority).

local p = require("rainby.palette")

---@class rainby.Palette
return {
  bg = p.neutral[950],
  bg_dark = p.neutral[900],
  bg_dark1 = p.neutral[950],
  bg_highlight = p.neutral[800],
  bg_visual = p.blue[900],
  bg_search = p.blue[700],
  black = p.neutral[950],
  white = p.neutral[50],
  border = p.neutral[700],
  border_highlight = p.blue[400],

  -- Tier 3 & 4 — Lower importance (outer low-chroma / neutral)
  fg = p.yellow[100], -- #fefdc3 L=0.981 C=0.074 CR=14.45 (variables & HTML text)
  fg_dark = p.neutral[200], -- #d1d1d1 L=0.861 C=0.000 CR=9.91 (UI secondary text)
  operator = p.neutral[300], -- #b0b0b0 L=0.757 C=0.000 CR=6.98 (operators, brackets, delimiters)
  tag_delimiter = p.neutral[400], -- #888888 L=0.627 C=0.000 CR=4.27 (HTML/XML `<`, `>`, `</`, `/>`)
  keyword_import = p.violet[400], -- #837ffa L=0.659 C=0.178 CR=4.60 (export/import: clearer than comments, quieter than const)
  fg_gutter = p.neutral[600],
  dark3 = p.neutral[600], -- #5d5d5d L=0.478 C=0.000 CR=2.30 (LspInlayHint, dimmest)
  dark5 = p.neutral[400],
  comment = p.neutral[500], -- #737373 L=0.556 C=0.000 CR=3.19 (comments)
  terminal_black = p.neutral[600],

  -- Tier 1 — Highest importance (most saturated / ramp center 400–500; keywords in crisp violet.200)
  purple = p.violet[200], -- #bdc2ff L=0.831 C=0.086 CR=8.88 (const, enum, interface, control keywords)
  magenta = p.violet[200], -- #bdc2ff L=0.831 C=0.086 CR=8.88 (statements, function keywords)
  yellow = p.yellow[500], -- #e9c209 L=0.824 C=0.168 CR=8.78 (types, interfaces, classes, enums)
  blue1 = p.yellow[500], -- #e9c209 L=0.824 C=0.168 CR=8.78 (types)
  blue = p.blue[400], -- #5f9efb L=0.699 C=0.152 CR=5.60 (constructors, UI accents, TODO)
  fn = p.blue[300], -- #a2c9fe L=0.827 C=0.086 CR=8.88 (function & method names)
  green = p.green[400], -- #b6d167 L=0.818 C=0.136 CR=8.87 (strings)

  -- Tier 2 — Medium importance (softer off-center 300 shades, C = 0.082–0.116)
  orange = p.orange[300], -- #fdc175 L=0.850 C=0.116 CR=9.41 (constants, numbers, null)
  red = p.red[300], -- #ffb4a3 L=0.836 C=0.091 CR=8.87 (`new`, `instanceof`, HTML tags, params)
  blue2 = p.blue[300], -- #a2c9fe L=0.827 C=0.086 CR=8.88 (builtin types italic: Error, number, string)
  cyan = p.cyan[300], -- #81d3e0 L=0.819 C=0.082 CR=8.88 (properties, fields, HTML attributes)
  green1 = p.cyan[300], -- #81d3e0 L=0.819 C=0.082 CR=8.88 (properties, fields)

  -- Auxiliary accents
  blue0 = p.blue[700], -- search / accent fill
  blue5 = p.neutral[300], -- neutral operators & delimiters
  blue6 = p.cyan[200], -- regexes
  blue7 = p.blue[800], -- diff text accent
  cyan_bright = p.cyan[400], -- #45b6cb (RainbowDelimiterCyan, distinct from cyan.300 attrs)
  green2 = p.cyan[400],
  teal = p.cyan[400],
  magenta2 = p.red[500], -- jump labels, selection accents
  red1 = p.red[500],

  -- Distinct hue families for diagnostics & comment tags
  error = p.red[500], -- Red (H=34°, L=0.676, CR=4.77) — FIXME / errors
  warning = p.orange[500], -- Orange (H=52°, L=0.721, CR=5.78) — WARN / HACK diagnostics
  info = p.blue[400], -- Blue (H=258°, L=0.699, CR=5.60) — TODO / info
  hint = p.green[400], -- Green (H=121°, L=0.818, CR=8.87) — NOTE / hints
  todo = p.blue[400], -- Blue (matches info / TODO)

  -- Calm tinted comment-tag badges (no neon blocks)
  todo_tags = {
    fix = { fg = p.red[400], bg = p.red[950] },
    todo = { fg = p.blue[400], bg = p.blue[950] },
    note = { fg = p.green[400], bg = p.green[950] },
    hack = { fg = p.orange[500], bg = p.orange[950] },
    warn = { fg = p.yellow[500], bg = p.yellow[950] },
    perf = { fg = p.violet[300], bg = p.violet[950] },
    test = { fg = p.cyan[400], bg = p.cyan[950] },
  },

  git = {
    add = p.green[400],
    change = p.blue[400],
    delete = p.red[500],
    ignore = p.neutral[500],
  },

  diff = {
    add = p.green[950],
    delete = p.red[950],
    change = p.blue[950],
    text = p.blue[900],
  },

  -- Matches Rainby Ghostty dark ANSI palette
  terminal = {
    black = p.neutral[900],
    black_bright = p.neutral[800],
    red = p.red[400],
    red_bright = p.red[300],
    green = p.green[400],
    green_bright = p.green[300],
    yellow = p.yellow[400],
    yellow_bright = p.yellow[300],
    blue = p.blue[400],
    blue_bright = p.blue[300],
    magenta = p.violet[400],
    magenta_bright = p.violet[300],
    cyan = p.cyan[400],
    cyan_bright = p.cyan[300],
    white = p.neutral[200],
    white_bright = p.neutral[100],
  },
}
