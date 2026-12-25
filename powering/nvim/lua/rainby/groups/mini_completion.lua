-- SPDX-License-Identifier: Apache-2.0
-- Derived from tokyonight.nvim (Copyright Folke Lemaitre, https://github.com/folke/tokyonight.nvim).
-- Modified for Rainby: adapted module references and highlight mappings for Rainby.

local M = {}

M.url = "https://github.com/echasnovski/mini.completion"

---@type rainby.HighlightsFn
function M.get(c)
  -- stylua: ignore
  return {
    MiniCompletionActiveParameter = { underline = true },
  }
end

return M
