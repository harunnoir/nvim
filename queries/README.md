# queries/ — treesitter query overrides

`queries/<language>/<kind>.scm` extends or replaces what a treesitter parser does.
Kinds: `highlights`, `folds`, `indents`, `injections`, `textobjects`.

Example in this folder: `queries/lua/folds.scm`. Its first line `;; extends` adds to
the default queries instead of replacing them, and it folds `if` and `for` blocks in Lua.

Try it: open a Lua file, put the cursor on an `if` and press `za`.
`:InspectTree` shows the node names to use in a query.

If a query has a typo, `:checkhealth vim.treesitter` points at it.
