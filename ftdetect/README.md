# ftdetect/ — teach Neovim a new file type

Each file here maps file names to a filetype. Neovim runs them at startup.

`solidity.lua` makes `*.sol` files filetype `solidity`, which switches on the
Solidity language server in `lsp/solidity.lua`.

To add your own, create `ftdetect/<name>.lua` and call `vim.filetype.add({ ... })`.
