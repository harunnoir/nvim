-- Teach Neovim that .sol files are Solidity (newer versions know it already; this keeps
-- it working either way).
vim.filetype.add({ extension = { sol = 'solidity' } })
