-- SPDX-License-Identifier: Apache-2.0
-- Derived from tokyonight.nvim (Copyright Folke Lemaitre, https://github.com/folke/tokyonight.nvim).
-- Modified for Rainby: adapted style resolution for Rainby `dark` and `light` modes.

local config = require("rainby.config")

local M = {}
---@type {light?: string, dark?: string}
M.styles = {}

---@param opts? rainby.Config
function M.load(opts)
  opts = require("rainby.config").extend(opts)
  local bg = vim.o.background
  local style_bg = opts.style == "light" and "light" or "dark"

  if bg ~= style_bg then
    if vim.g.colors_name == "rainby-" .. opts.style then
      opts.style = bg == "light" and (M.styles.light or opts.light_style or "light") or (M.styles.dark or "dark")
    else
      vim.o.background = style_bg
    end
  end
  M.styles[vim.o.background] = opts.style
  return require("rainby.theme").setup(opts)
end

M.setup = config.setup

return M
