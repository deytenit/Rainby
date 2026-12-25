-- SPDX-License-Identifier: Apache-2.0
-- Derived from tokyonight.nvim (Copyright Folke Lemaitre, https://github.com/folke/tokyonight.nvim).
-- Modified for Rainby: adapted module references and highlight mappings for Rainby.

local M = {}

M.url = "https://github.com/nvimdev/indentmini.nvim"

---@type rainby.HighlightsFn
function M.get(c, opts)
  -- stylua: ignore
  return {
    IndentLine                 = { fg = c.fg_gutter, nocombine = true },
    IndentLineCurrent          = { fg = c.blue1, nocombine = true },
  }
end

return M
