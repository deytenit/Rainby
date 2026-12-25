-- SPDX-License-Identifier: Apache-2.0
-- Derived from tokyonight.nvim (Copyright Folke Lemaitre, https://github.com/folke/tokyonight.nvim).
-- Modified for Rainby: adapted module references and highlight mappings for Rainby.

local Util = require("rainby.util")

local M = {}

---@type rainby.HighlightsFn
function M.get(c, opts)
  -- stylua: ignore
  local ret = {
    ["@annotation"]                 = "PreProc",
    ["@attribute"]                  = "PreProc",
    ["@boolean"]                    = "Boolean",
    ["@character"]                  = "Character",
    ["@character.printf"]           = "SpecialChar",
    ["@character.special"]          = "SpecialChar",
    ["@comment"]                    = "Comment",
    ["@comment.error"]              = { fg = c.todo_tags.fix.fg, bg = c.todo_tags.fix.bg, bold = true },
    ["@comment.hint"]               = { fg = c.todo_tags.note.fg, bg = c.todo_tags.note.bg, bold = true },
    ["@comment.info"]               = { fg = c.todo_tags.todo.fg, bg = c.todo_tags.todo.bg, bold = true },
    ["@comment.note"]               = { fg = c.todo_tags.note.fg, bg = c.todo_tags.note.bg, bold = true },
    ["@comment.todo"]               = { fg = c.todo_tags.todo.fg, bg = c.todo_tags.todo.bg, bold = true },
    ["@comment.warning"]            = { fg = c.todo_tags.warn.fg, bg = c.todo_tags.warn.bg, bold = true },
    ["@constant"]                   = "Constant",
    ["@constant.builtin"]           = { fg = c.orange },
    ["@constant.macro"]             = "Define",
    ["@constructor"]                = { fg = c.blue }, -- Constructor calls and definitions (`new Map()`, class constructors)
    ["@constructor.tsx"]            = { fg = c.yellow },
    ["@diff.delta"]                 = "DiffChange",
    ["@diff.minus"]                 = "DiffDelete",
    ["@diff.plus"]                  = "DiffAdd",
    ["@function"]                   = "Function",
    ["@function.builtin"]           = "Function",
    ["@function.call"]              = "@function",
    ["@function.macro"]             = "Macro",
    ["@function.method"]            = "Function",
    ["@function.method.call"]       = "@function.method",
    ["@keyword"]                    = { fg = c.purple, style = opts.styles.keywords }, -- For keywords that don't fall in previous categories.
    ["@keyword.conditional"]        = "Conditional",
    ["@keyword.coroutine"]          = "@keyword",
    ["@keyword.debug"]              = "Debug",
    ["@keyword.directive"]          = "PreProc",
    ["@keyword.directive.define"]   = "Define",
    ["@keyword.exception"]          = "Exception",
    ["@keyword.export"]             = { fg = c.keyword_import, style = opts.styles.keywords },
    ["@keyword.function"]           = { fg = c.magenta, style = opts.styles.functions }, -- For keywords used to define a function.
    ["@keyword.import"]             = { fg = c.keyword_import, style = opts.styles.keywords },
    ["@keyword.modifier"]           = "@keyword", -- C++ `const`, `constexpr`, `public`, `private`, `inline`; TS `readonly`
    ["@keyword.operator"]           = { fg = c.red }, -- `new`, `instanceof`, `typeof`, `keyof`, `as`, `in`
    ["@keyword.repeat"]             = "Repeat",
    ["@keyword.return"]             = "@keyword",
    ["@keyword.storage"]            = "StorageClass",
    ["@label"]                      = { fg = c.blue }, -- For labels: `label:` in C and `:label:` in Lua.
    ["@markup"]                     = "@none",
    ["@markup.emphasis"]            = { italic = true },
    ["@markup.environment"]         = "Macro",
    ["@markup.environment.name"]    = "Type",
    ["@markup.heading"]             = { fg = c.fg, bold = true },
    ["@markup.italic"]              = { italic = true },
    ["@markup.link"]                = { fg = c.teal },
    ["@markup.link.label"]          = "SpecialChar",
    ["@markup.link.label.symbol"]   = "Identifier",
    ["@markup.link.url"]            = "Underlined",
    ["@markup.list"]                = { fg = c.blue5 }, -- For special punctutation that does not fall in the categories before.
    ["@markup.list.checked"]        = { fg = c.green1 }, -- For brackets and parens.
    ["@markup.list.markdown"]       = { fg = c.orange, bold = true },
    ["@markup.list.unchecked"]      = { fg = c.blue }, -- For brackets and parens.
    ["@markup.math"]                = "Special",
    ["@markup.raw"]                 = "String",
    ["@markup.raw.markdown_inline"] = { bg = c.terminal_black, fg = c.blue },
    ["@markup.strikethrough"]       = { strikethrough = true },
    ["@markup.strong"]              = { bold = true },
    ["@markup.underline"]           = { underline = true },
    ["@module"]                     = "Include",
    ["@module.builtin"]             = { fg = c.red }, -- Variable names that are defined by the languages, like `this` or `self`.
    ["@namespace.builtin"]          = "@variable.builtin",
    ["@none"]                       = {},
    ["@number"]                     = "Number",
    ["@number.float"]               = "Float",
    ["@operator"]                   = { fg = c.operator }, -- For any operator: `+`, `=`, `===`, `=>`, etc.
    ["@property"]                   = { fg = c.cyan },
    ["@punctuation.bracket"]        = { fg = c.operator }, -- For brackets and parens.
    ["@punctuation.delimiter"]      = { fg = c.operator }, -- For delimiters ie: `.`, `:`, `,`
    ["@punctuation.special"]        = { fg = c.cyan }, -- For special symbols (e.g. `${}` in string interpolation)
    ["@punctuation.special.markdown"] = { fg = c.orange }, -- For special symbols (e.g. `{}` in string interpolation)
    ["@string"]                     = "String",
    ["@string.documentation"]       = { fg = c.yellow },
    ["@string.escape"]              = { fg = c.magenta }, -- For escape characters within a string.
    ["@string.regexp"]              = { fg = c.blue6 }, -- For regexes.
    ["@tag"]                        = { fg = c.red },
    ["@tag.attribute"]              = { fg = c.cyan },
    ["@tag.delimiter"]              = { fg = c.tag_delimiter },
    ["@tag.delimiter.tsx"]          = { fg = c.tag_delimiter },
    ["@tag.tsx"]                    = { fg = c.red },
    ["@tag.javascript"]             = { fg = c.red },
    ["@type"]                       = "Type",
    ["@type.builtin"]               = { fg = c.blue2, italic = true },
    ["@type.definition"]            = "Typedef",
    ["@type.qualifier"]             = "@keyword",
    ["@variable"]                   = { fg = c.fg, style = opts.styles.variables }, -- Any variable name that does not have another highlight.
    ["@variable.builtin"]           = { fg = c.red }, -- Variable names that are defined by the languages, like `this` or `self`.
    ["@variable.member"]            = { fg = c.cyan }, -- For fields & properties.
    ["@variable.parameter"]         = { fg = c.red, italic = true }, -- For parameters of a function.
    ["@variable.parameter.builtin"] = { fg = c.red, italic = true }, -- For builtin parameters of a function, e.g. "..." or Smali's p[1-99]
  }

  for i, color in ipairs(c.rainbow) do
    ret["@markup.heading." .. i .. ".markdown"] = { fg = color, bold = true, bg = Util.blend_bg(color, 0.1) }
  end
  return ret
end

return M
