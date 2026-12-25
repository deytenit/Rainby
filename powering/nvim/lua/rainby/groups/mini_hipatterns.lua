-- SPDX-License-Identifier: Apache-2.0
-- Derived from tokyonight.nvim (Copyright Folke Lemaitre, https://github.com/folke/tokyonight.nvim).
-- Modified for Rainby: adapted module references and highlight mappings for Rainby.

local M = {}

M.url = "https://github.com/echasnovski/mini.hipatterns"

---@type rainby.HighlightsFn
function M.get(c)
  -- stylua: ignore
  return {
    MiniHipatternsFixme = { fg = c.todo_tags.fix.fg, bg = c.todo_tags.fix.bg, bold = true },
    MiniHipatternsHack  = { fg = c.todo_tags.hack.fg, bg = c.todo_tags.hack.bg, bold = true },
    MiniHipatternsNote  = { fg = c.todo_tags.note.fg, bg = c.todo_tags.note.bg, bold = true },
    MiniHipatternsTodo  = { fg = c.todo_tags.todo.fg, bg = c.todo_tags.todo.bg, bold = true },
  }
end

return M
