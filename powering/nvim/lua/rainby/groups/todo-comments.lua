-- SPDX-License-Identifier: Apache-2.0
-- Derived from tokyonight.nvim highlight-group architecture (Copyright Folke Lemaitre, https://github.com/folke/tokyonight.nvim).
-- Color values from the Rainby palette (Copyright Vladimir Eremin, CC-BY-4.0).
-- Added for Rainby: distinct, perceptually balanced comment-tag highlights for todo-comments.nvim.

local M = {}

M.url = "https://github.com/folke/todo-comments.nvim"

---@type rainby.HighlightsFn
function M.get(c, opts)
  local sign_bg = opts.transparent and c.none or c.bg
  local t = c.todo_tags

  local function tag(spec)
    return {
      bg = { fg = spec.fg, bg = spec.bg, bold = true },
      fg = { fg = spec.fg },
      sign = { fg = spec.fg, bg = sign_bg },
    }
  end

  local fix = tag(t.fix)
  local todo = tag(t.todo)
  local note = tag(t.note)
  local hack = tag(t.hack)
  local warn = tag(t.warn)
  local perf = tag(t.perf)
  local test = tag(t.test)

  -- stylua: ignore
  return {
    TodoBgFIX  = fix.bg,
    TodoFgFIX  = fix.fg,
    TodoSignFIX = fix.sign,

    TodoBgTODO = todo.bg,
    TodoFgTODO = todo.fg,
    TodoSignTODO = todo.sign,

    TodoBgNOTE = note.bg,
    TodoFgNOTE = note.fg,
    TodoSignNOTE = note.sign,

    TodoBgHACK = hack.bg,
    TodoFgHACK = hack.fg,
    TodoSignHACK = hack.sign,

    TodoBgWARN = warn.bg,
    TodoFgWARN = warn.fg,
    TodoSignWARN = warn.sign,

    TodoBgPERF = perf.bg,
    TodoFgPERF = perf.fg,
    TodoSignPERF = perf.sign,

    TodoBgTEST = test.bg,
    TodoFgTEST = test.fg,
    TodoSignTEST = test.sign,
  }
end

return M
