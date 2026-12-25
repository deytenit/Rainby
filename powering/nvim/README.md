# Rainby for Neovim

Dark and light Neovim colorscheme powered strictly by the [Rainby](../../README.md) palette (`50`–`950` across all 8 families).

## Installation (`lazy.nvim`)

```lua
{
  dir = vim.fn.expand("~/.dotfiles/themes/rainby/powering/nvim"),
  name = "rainby",
  lazy = false,
  priority = 1000,
  opts = {
    style = "dark",
    light_style = "light",
    transparent = true,
    dim_inactive = true,
    styles = {
      sidebars = "transparent",
      floats = "transparent",
      comments = { italic = true },
    },
    on_highlights = function(hl, c)
      hl.CursorLineNr = { fg = c.blue, bold = true }
    end,
  },
  config = function(_, opts)
    require("rainby").setup(opts)
    vim.cmd.colorscheme("rainby")
  end,
}
```

## Usage

- `:colorscheme rainby` — follows `vim.o.background` (`dark` or `light`) and switches automatically when `vim.o.background` changes.
- `:colorscheme rainby-dark` — forces the dark variant.
- `:colorscheme rainby-light` — forces the light variant.

## License & Attribution

- Highlight-group structure and theme loader are derived from [tokyonight.nvim](https://github.com/folke/tokyonight.nvim) (Copyright Folke Lemaitre), licensed under the [Apache License 2.0](./LICENSE-APACHE-2.0).
- The Rainby color palette is Copyright Vladimir Eremin, licensed under [CC-BY-4.0](../../LICENSE).
- See [NOTICE](./NOTICE) for full attribution and modification details.
