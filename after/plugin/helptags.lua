-- Build the :help tags for doc/ the first time (doc/tags is not committed).
-- Afterwards `:help config` works.
local doc = vim.fn.stdpath('config') .. '/doc'
if vim.fn.filereadable(doc .. '/tags') == 0 then
    pcall(vim.cmd.helptags, doc)
end
