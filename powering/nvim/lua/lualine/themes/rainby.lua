-- SPDX-License-Identifier: Apache-2.0
-- Derived from tokyonight.nvim (Copyright Folke Lemaitre, https://github.com/folke/tokyonight.nvim).
-- Modified for Rainby: automatic dark/light lualine theme entrypoint.

return require("lualine.themes._rainby").get(vim.o.background == "light" and "light" or "dark")
