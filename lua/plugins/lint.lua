-- Linting for Python. Other languages are linted by their language server:
-- clippy through rust-analyzer, clang-tidy through clangd, Biome for JS/TS, and
-- gopls for Go. See lua/config/lsp.lua.
-- Runs on open, on save and on leaving insert mode, never per keystroke.
return {
    'mfussenegger/nvim-lint',
    config = function()
        local lint = require('lint')
        lint.linters_by_ft = {
            -- Types are checked by basedpyright (lua/config/lsp.lua); a second type
            -- checker would only show the same problem twice.
            python = { 'flake8' },
        }

        vim.api.nvim_create_autocmd({ 'BufReadPost', 'BufWritePost', 'InsertLeave' }, {
            group = vim.api.nvim_create_augroup('config_lint', { clear = true }),
            desc = 'Run the linters for this filetype',
            callback = function()
                lint.try_lint(nil, { ignore_errors = true })
            end,
        })
    end,
}
