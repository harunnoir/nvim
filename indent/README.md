# indent/ — indent rules for a filetype

Neovim loads `indent/<filetype>.vim` for you, and it decides how far a new line
is indented (`o`, `O`, Enter in insert mode, and the `=` operator).

Example in this folder: `notes.vim` for the `notes` filetype.
- A heading (`# ...`) goes to column 0.
- Any other line keeps the previous line's indent, and goes one level deeper after a
  line that ends with `:`.

Try it: `nvim todo.notes`, type `Shopping list:` then Enter, and the cursor is indented.
Reindent a whole file with `gg=G`.

Most languages already ship indent rules, so you only add a file here for your own filetypes.
