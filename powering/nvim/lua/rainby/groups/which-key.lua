-- SPDX-License-Identifier: Apache-2.0
-- Derived from tokyonight.nvim (Copyright Folke Lemaitre, https://github.com/folke/tokyonight.nvim).
-- Modified for Rainby: adapted module references and highlight mappings for Rainby.

local M = {}

M.url = "https://github.com/folke/which-key.nvim"

---@type rainby.HighlightsFn
function M.get(c, opts)
  -- stylua: ignore
  return {
    WhichKey          = { fg = c.cyan },
    WhichKeyGroup     = { fg = c.blue },
    WhichKeyDesc      = { fg = c.magenta },
    WhichKeySeparator = { fg = c.comment },
    WhichKeyNormal     = { bg = c.bg_sidebar },
    WhichKeyValue     = { fg = c.dark5 },
  }
end

return M
