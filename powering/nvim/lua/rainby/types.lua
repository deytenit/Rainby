-- SPDX-License-Identifier: Apache-2.0
-- Derived from tokyonight.nvim (Copyright Folke Lemaitre, https://github.com/folke/tokyonight.nvim).
-- Modified for Rainby: renamed LuaLS annotation types to `rainby`.

---@class rainby.Highlight: vim.api.keyset.highlight
---@field style? vim.api.keyset.highlight

---@alias rainby.Highlights table<string, rainby.Highlight|string>

---@alias rainby.HighlightsFn fun(colors: rainby.ColorScheme, opts: rainby.Config): rainby.Highlights

---@class rainby.Cache
---@field groups rainby.Highlights
---@field inputs table
