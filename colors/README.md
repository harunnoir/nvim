# colors/ — a colorscheme of your own

Empty on purpose: the colorschemes in use come from plugins (`lua/plugins/colorscheme.lua`,
`extra/colorschemes.lua`), and per-scheme tweaks live in `after/plugin/highlights.lua`.
Put `colors/<name>.lua` here only to write a whole scheme yourself; `:colorscheme <name>`
finds it (Tab lists every scheme). Neovim ignores this README.

Example, `colors/mine.lua`:

```lua
vim.cmd.highlight('clear')
vim.g.colors_name = 'mine'
vim.o.background = 'dark'

local set = vim.api.nvim_set_hl
set(0, 'Normal', { fg = '#d4be98', bg = '#282828' })
set(0, 'Comment', { fg = '#928374', italic = true })
set(0, 'String', { fg = '#a9b665' })
set(0, 'Function', { fg = '#7daea3' })
set(0, 'Keyword', { fg = '#ea6962' })
set(0, 'DiagnosticError', { fg = '#ea6962' })
set(0, 'DiagnosticWarn', { fg = '#d8a657' })
```

Start from `:highlight` and `:Inspect` to see which groups exist. The statusline
and Oil marks borrow `DiagnosticError`, `DiagnosticWarn` and `Special`, so define those.
