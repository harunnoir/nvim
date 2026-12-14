" Example indent file for *.notes. Runs when you press o, O or Enter in insert mode, and for ==:
" a heading (#) goes to column 0; any other line keeps the previous line's indent, one level
" deeper after a line that ends with a colon.
if exists('b:did_indent')
    finish
endif
let b:did_indent = 1

setlocal indentexpr=GetNotesIndent()
setlocal indentkeys=o,O,!^F
let b:undo_indent = 'setlocal indentexpr< indentkeys<'

if exists('*GetNotesIndent')
    finish
endif

function! GetNotesIndent() abort
    if getline(v:lnum) =~# '^#'
        return 0
    endif
    let prev = prevnonblank(v:lnum - 1)
    if prev == 0
        return 0
    endif
    let indent = indent(prev)
    if getline(prev) =~# ':\s*$'
        let indent += shiftwidth()
    endif
    return indent
endfunction
