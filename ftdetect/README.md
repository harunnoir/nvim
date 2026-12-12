# ftdetect/ — teach Neovim which filetype a file is

Nothing lives here yet, because Neovim already recognises every file type this
config uses. Add a file when it guesses wrong or does not know a name.
Neovim reads `*.lua` and `*.vim` files here at startup and ignores this README.

Example, `ftdetect/justfile.lua`: treat files named `justfile` as the `just` filetype.

```lua
vim.filetype.add({
    filename = { justfile = 'just' },
    extension = { env = 'sh' },          -- *.env files behave like shell
    pattern = { ['.*/%.github/workflows/.*%.ya?ml'] = 'yaml' },
})
```

Check the result with `:set filetype?` in the file. The filetype then selects
`after/ftplugin/<filetype>.lua` (indent and columns) and the server in `lsp/`.
