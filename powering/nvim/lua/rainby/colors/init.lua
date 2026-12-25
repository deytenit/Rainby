-- SPDX-License-Identifier: Apache-2.0
-- Derived from tokyonight.nvim (Copyright Folke Lemaitre, https://github.com/folke/tokyonight.nvim).
-- Modified for Rainby: loads Rainby dark/light palettes directly without off-palette color synthesis.

local Util = require("rainby.util")

local M = {}

---@type table<string, rainby.Palette|fun(opts:rainby.Config):rainby.Palette>
M.styles = setmetatable({}, {
  __index = function(_, style)
    return vim.deepcopy(Util.mod("rainby.colors." .. style))
  end,
})

---@param opts? rainby.Config
function M.setup(opts)
  opts = require("rainby.config").extend(opts)

  local style = opts.style == "light" and "light" or "dark"
  local palette = M.styles[style]
  if type(palette) == "function" then
    palette = palette(opts) --[[@as rainby.Palette]]
  end

  ---@class rainby.ColorScheme: rainby.Palette
  local colors = palette

  Util.bg = colors.bg
  Util.fg = colors.fg

  colors.none = "NONE"

  -- Popups and statusline use the subtle elevated/recessed surface
  colors.bg_popup = colors.bg_dark
  colors.bg_statusline = colors.bg_dark

  -- Sidebar and Floats are configurable
  colors.bg_sidebar = opts.styles.sidebars == "transparent" and colors.none
    or opts.styles.sidebars == "dark" and colors.bg_dark
    or colors.bg

  colors.bg_float = opts.styles.floats == "transparent" and colors.none
    or opts.styles.floats == "dark" and colors.bg_dark
    or colors.bg

  colors.fg_sidebar = colors.fg_dark
  colors.fg_float = colors.fg

  colors.rainbow = {
    colors.blue,
    colors.yellow,
    colors.green,
    colors.teal,
    colors.magenta,
    colors.purple,
    colors.orange,
    colors.red,
  }

  opts.on_colors(colors)

  return colors, opts
end

return M
