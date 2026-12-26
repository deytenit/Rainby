-- SPDX-License-Identifier: Apache-2.0
-- Derived from tokyonight.nvim (Copyright Folke Lemaitre, https://github.com/folke/tokyonight.nvim).
-- Modified for Rainby: renamed module and defaults to `rainby` (`dark` and `light` styles).

local M = {}

M.version = "1.0.1"

---@class rainby.Config
---@field on_colors fun(colors: rainby.ColorScheme)
---@field on_highlights fun(highlights: rainby.Highlights, colors: rainby.ColorScheme)
M.defaults = {
  style = "dark", -- `dark` or `light`
  light_style = "light", -- style used when `vim.o.background == "light"`
  transparent = false, -- disable setting the background color
  terminal_colors = true, -- configure `:terminal` colors in Neovim
  styles = {
    comments = { italic = true },
    keywords = { italic = true },
    functions = {},
    variables = {},
    -- Background styles: "dark", "transparent" or "normal"
    sidebars = "dark",
    floats = "dark",
  },
  dim_inactive = false, -- dims inactive windows
  lualine_bold = false, -- bold section headers in the lualine theme

  ---@param colors rainby.ColorScheme
  on_colors = function(colors) end,

  ---@param highlights rainby.Highlights
  ---@param colors rainby.ColorScheme
  on_highlights = function(highlights, colors) end,

  cache = true, -- cache computed highlight groups for faster startup

  ---@type table<string, boolean|{enabled:boolean}>
  plugins = {
    all = package.loaded.lazy == nil,
    auto = true,
  },
}

---@type rainby.Config
M.options = nil

---@param options? rainby.Config
function M.setup(options)
  M.options = vim.tbl_deep_extend("force", {}, M.defaults, options or {})
end

---@param opts? rainby.Config
function M.extend(opts)
  return opts and vim.tbl_deep_extend("force", {}, M.options, opts) or M.options
end

setmetatable(M, {
  __index = function(_, k)
    if k == "options" then
      return M.defaults
    end
  end,
})

return M
