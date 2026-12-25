-- SPDX-License-Identifier: Apache-2.0
-- Derived from tokyonight.nvim (Copyright Folke Lemaitre, https://github.com/folke/tokyonight.nvim).
-- Modified for Rainby: entrypoint for automatic dark/light Rainby colorscheme selection.

require("rainby").load({
  style = vim.o.background == "light" and require("rainby.config").options.light_style or nil,
})
