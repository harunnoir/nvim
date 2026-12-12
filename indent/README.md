# indent/ — how a language auto-indents when you press Enter or `=`

Empty on purpose: the built-in rules, plus treesitter, indent every language
in this config. Add `indent/<filetype>.lua` only when a language indents wrongly
and the fix is more than a width (widths go in `after/ftplugin/<filetype>.lua`).
Neovim loads `indent/<filetype>.lua` or `.vim` when a buffer gets that filetype
and ignores this README.

Example, `indent/zig.lua`: indent like C.

```lua
if vim.b.did_indent then
    return
end
vim.b.did_indent = true

vim.bo.cindent = true
vim.bo.cinoptions = 'l1,:0,(0,W4'
vim.b.undo_indent = 'setlocal cindent< cinoptions<'
```

Test with `gg=G` on a messy file and check `:set indentexpr? cindent?`.
