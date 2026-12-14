# ftdetect/ — teach Neovim a new file type

Each file here maps file names to a filetype. Neovim runs them at startup.

Examples in this folder:
- `notes.lua`: any `*.notes` file becomes filetype `notes`.
- `solidity.lua`: `*.sol` files become `solidity` (used by the Solidity language server).

Try it: `nvim todo.notes`, then `:set filetype?` prints `filetype=notes`. The same
filetype then loads `syntax/notes.vim`, `indent/notes.vim` and `after/ftplugin/notes.lua`.

To add your own, copy `notes.lua` and change the extension and the filetype name.
