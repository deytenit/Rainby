-- SPDX-License-Identifier: Apache-2.0
-- Derived from tokyonight.nvim (Copyright Folke Lemaitre, https://github.com/folke/tokyonight.nvim).
-- Color values from the Rainby palette (Copyright Vladimir Eremin, CC-BY-4.0).
-- Modified for Rainby: distinct 7-hue balanced Rainby rainbow-delimiters cycle.

local M = {}

M.url = "https://github.com/HiPhish/rainbow-delimiters.nvim"

---@type rainby.HighlightsFn
function M.get(c)
  -- stylua: ignore
  return {
    RainbowDelimiterRed    = { fg = c.red },
    RainbowDelimiterYellow = { fg = c.yellow },
    RainbowDelimiterBlue   = { fg = c.blue },
    RainbowDelimiterOrange = { fg = c.orange },
    RainbowDelimiterGreen  = { fg = c.green },
    RainbowDelimiterViolet = { fg = c.purple },
    RainbowDelimiterCyan   = { fg = c.cyan_bright },
  }
end

return M
