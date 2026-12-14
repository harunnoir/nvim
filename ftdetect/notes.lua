-- Example: *.notes files are my plain-text notes. The filetype then loads
-- syntax/notes.vim, indent/notes.vim and after/ftplugin/notes.lua.
vim.filetype.add({ extension = { notes = 'notes' } })
