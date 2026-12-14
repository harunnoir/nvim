" Example syntax file: highlighting for *.notes (headings, checkboxes, @tags, keywords).
" Linking to standard groups keeps it readable in every colorscheme.
if exists('b:current_syntax')
    finish
endif

syntax match notesHeading /^#\+\s.*$/
syntax match notesDone /^\s*\[x\]\s.*$/
syntax match notesTodo /^\s*\[ \]/
syntax match notesTag /@\w\+/
syntax match notesUrl /https\?:\/\/\S\+/
syntax keyword notesKeyword TODO FIXME NOTE IDEA QUESTION

highlight default link notesHeading Title
highlight default link notesDone Comment
highlight default link notesTodo Todo
highlight default link notesTag Identifier
highlight default link notesUrl Underlined
highlight default link notesKeyword Todo

let b:current_syntax = 'notes'
