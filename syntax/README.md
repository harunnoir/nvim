# syntax/ — regex-based highlighting for a file type

Empty on purpose: treesitter highlights every language in this config, and
Neovim ships the classic syntax files for the rest. Add `syntax/<filetype>.vim`
for a format nothing highlights, such as your own log or notes format.
Neovim ignores this README.

Example, `syntax/mylog.vim` (pair it with `vim.filetype.add` in `ftdetect/`):

```vim
if exists('b:current_syntax')
    finish
endif

syntax match MyLogError /\<ERROR\>.*/
syntax match MyLogWarn  /\<WARN\>.*/
syntax match MyLogTime  /^\d\d:\d\d:\d\d/

highlight default link MyLogError ErrorMsg
highlight default link MyLogWarn  WarningMsg
highlight default link MyLogTime  Comment

let b:current_syntax = 'mylog'
```

Linking to existing groups (as above) keeps it readable in every colorscheme.
`:Inspect` shows which group is under the cursor.
