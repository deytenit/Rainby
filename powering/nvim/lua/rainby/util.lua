-- SPDX-License-Identifier: Apache-2.0
-- Derived from tokyonight.nvim (Copyright Folke Lemaitre, https://github.com/folke/tokyonight.nvim).
-- Modified for Rainby: replaced raw RGB/HSLuv color synthesis with family-aware OKLab snapping
-- onto Rainby's 88 defined palette shades so no off-palette hex colors are produced.

local Palette = require("rainby.palette")

local M = {}

M.bg = Palette.neutral[950]
M.fg = Palette.neutral[50]

local uv = vim.uv or vim.loop

---@param c string
local function rgb(c)
  c = string.lower(c)
  return { tonumber(c:sub(2, 3), 16), tonumber(c:sub(4, 5), 16), tonumber(c:sub(6, 7), 16) }
end

local function srgb_to_linear(v)
  if v <= 0.04045 then
    return v / 12.92
  end
  return ((v + 0.055) / 1.055) ^ 2.4
end

local function cbrt(x)
  if x <= 0 then
    return 0
  end
  return x ^ (1 / 3)
end

local function rgb01_to_oklab(r, g, b)
  r = srgb_to_linear(r)
  g = srgb_to_linear(g)
  b = srgb_to_linear(b)
  local l = 0.4122214708 * r + 0.5363325363 * g + 0.0514459929 * b
  local m = 0.2119034982 * r + 0.6806995451 * g + 0.1073969566 * b
  local s = 0.0883024619 * r + 0.2817188376 * g + 0.6299787005 * b
  local l_ = cbrt(l)
  local m_ = cbrt(m)
  local s_ = cbrt(s)
  return {
    0.2104542553 * l_ + 0.7936177850 * m_ - 0.0040720468 * s_,
    1.9779984951 * l_ - 2.4285922050 * m_ + 0.4505937099 * s_,
    0.0259040371 * l_ + 0.7827717662 * m_ - 0.8086757660 * s_,
  }
end

local hex_to_family = {}
local shades_by_family = {}
local all_shades = {}

for family, shades in pairs(Palette) do
  shades_by_family[family] = {}
  for _, hex in pairs(shades) do
    local lower = string.lower(hex)
    local c = rgb(lower)
    local entry = {
      hex = lower,
      family = family,
      lab = rgb01_to_oklab(c[1] / 255, c[2] / 255, c[3] / 255),
    }
    hex_to_family[lower] = family
    table.insert(shades_by_family[family], entry)
    table.insert(all_shades, entry)
  end
end

local function nearest_in(lab, candidates)
  local best_hex = candidates[1].hex
  local best_dist = math.huge
  for i = 1, #candidates do
    local cand = candidates[i]
    local dL = lab[1] - cand.lab[1]
    local da = lab[2] - cand.lab[2]
    local db = lab[3] - cand.lab[3]
    local dist = dL * dL + da * da + db * db
    if dist < best_dist then
      best_dist = dist
      best_hex = cand.hex
    end
  end
  return best_hex
end

--- Snap an arbitrary RGB color (0..1 channels) to the closest Rainby shade in OKLab.
---@param r number
---@param g number
---@param b number
---@param family? string
function M.nearest_rgb(r, g, b, family)
  local lab = rgb01_to_oklab(r, g, b)
  local candidates = (family and shades_by_family[family]) or all_shades
  return nearest_in(lab, candidates)
end

--- Snap any `#rrggbb` hex string to the closest Rainby shade in OKLab.
---@param hex string
---@param family? string
function M.nearest(hex, family)
  if hex == "NONE" then
    return hex
  end
  local lower = string.lower(hex)
  if not family and hex_to_family[lower] then
    return lower
  end
  local c = rgb(lower)
  return M.nearest_rgb(c[1] / 255, c[2] / 255, c[3] / 255, family)
end

local me = debug.getinfo(1, "S").source:sub(2)
me = vim.fn.fnamemodify(me, ":h:h")

function M.mod(modname)
  if package.loaded[modname] then
    return package.loaded[modname]
  end
  local ret = assert(loadfile(me .. "/" .. modname:gsub("%.", "/") .. ".lua"))()
  package.loaded[modname] = ret
  return ret
end

--- Blend foreground toward background and snap to the closest Rainby shade.
--- Preserves the foreground's Rainby family when blending against a neutral shade.
---@param foreground string
---@param alpha number|string
---@param background string
function M.blend(foreground, alpha, background)
  if foreground == "NONE" or background == "NONE" then
    return foreground
  end
  alpha = type(alpha) == "string" and (tonumber(alpha, 16) / 0xff) or alpha
  local bg = rgb(background)
  local fg = rgb(foreground)

  local r = math.min(math.max(0, alpha * fg[1] + (1 - alpha) * bg[1]), 255) / 255
  local g = math.min(math.max(0, alpha * fg[2] + (1 - alpha) * bg[2]), 255) / 255
  local b = math.min(math.max(0, alpha * fg[3] + (1 - alpha) * bg[3]), 255) / 255

  local fg_fam = hex_to_family[string.lower(foreground)]
  local bg_fam = hex_to_family[string.lower(background)]
  local family = nil
  if fg_fam and (bg_fam == "neutral" or bg_fam == fg_fam) then
    family = fg_fam
  end

  return M.nearest_rgb(r, g, b, family)
end

function M.blend_bg(hex, amount, bg)
  return M.blend(hex, amount, bg or M.bg)
end
M.darken = M.blend_bg

function M.blend_fg(hex, amount, fg)
  return M.blend(hex, amount, fg or M.fg)
end
M.lighten = M.blend_fg

---@param groups rainby.Highlights
---@return table<string, vim.api.keyset.highlight>
function M.resolve(groups)
  for _, hl in pairs(groups) do
    if type(hl) == "table" and type(hl.style) == "table" then
      for k, v in pairs(hl.style) do
        hl[k] = v
      end
      hl.style = nil
    end
  end
  return groups
end

---@param file string
function M.read(file)
  local fd = assert(io.open(file, "r"))
  ---@type string
  local data = fd:read("*a")
  fd:close()
  return data
end

---@param file string
---@param contents string
function M.write(file, contents)
  vim.fn.mkdir(vim.fn.fnamemodify(file, ":h"), "p")
  local fd = assert(io.open(file, "w+"))
  fd:write(contents)
  fd:close()
end

M.cache = {}

function M.cache.file(key)
  return vim.fn.stdpath("cache") .. "/rainby-" .. key .. ".json"
end

---@param key string
function M.cache.read(key)
  ---@type boolean, rainby.Cache
  local ok, ret = pcall(function()
    return vim.json.decode(M.read(M.cache.file(key)), {
      luanil = {
        object = true,
        array = true,
      },
    })
  end)
  return ok and ret or nil
end

---@param key string
---@param data rainby.Cache
function M.cache.write(key, data)
  pcall(M.write, M.cache.file(key), vim.json.encode(data))
end

function M.cache.clear()
  for _, style in ipairs({ "dark", "light" }) do
    uv.fs_unlink(M.cache.file(style))
  end
end

return M
