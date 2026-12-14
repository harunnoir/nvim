# syntax/ — regex highlighting for a filetype

`syntax/<filetype>.vim` colors a filetype that has no treesitter parser. Link to
standard groups (`Title`, `Comment`, `Todo`...) so it works in every colorscheme.

Example in this folder: `notes.vim` for the `notes` filetype.
- `# Heading` lines are titles, `[ ]` and `[x]` are checkboxes, `@tag` and URLs are colored.

Try it: `nvim todo.notes` and type a few lines like `# Plan`, `[ ] buy milk`, `TODO @home`.
`:Inspect` on a word shows which highlight group it got.

For a language that has a treesitter parser, use `queries/` instead.
