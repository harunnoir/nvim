# doc/ — your own `:help` pages

Empty on purpose: the README and `KEYS.md` are the documentation. Put a
`doc/<name>.txt` here if you want the notes inside Neovim, searchable with
`:help` (or `<leader>fh`). Neovim ignores this README and only reads `*.txt`.

Example, `doc/nvim-config.txt`:

```text
*nvim-config.txt*   Notes for my configuration

                                                              *nvim-config-keys*
Keys ~
  <leader>cf   format the buffer          <leader>r    run selection or buffer

                                                              *nvim-config-langs*
Languages ~
  Add one by dropping a file in lsp/ (see the README).
```

After adding or changing a file, generate the tags with `:helptags ALL`
(or `:helptags ~/.config/nvim/doc`). Then `:help nvim-config-keys` works.
The generated `doc/tags` file is ignored by git.
