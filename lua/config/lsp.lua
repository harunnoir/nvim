-- Language servers. One file per server in lsp/ (Neovim reads them by itself);
-- this file only switches them on. A server is enabled only if its binary exists,
-- so a language you have not installed (sh/lang/*.sh) costs nothing and raises
-- no errors. To add a language, drop a file in lsp/ (copy lsp/gopls.lua).

-- Completion needs to tell servers what it can display.
local capabilities = vim.lsp.protocol.make_client_capabilities()
local ok, blink = pcall(require, 'blink.cmp')
if ok then
    capabilities = blink.get_lsp_capabilities(capabilities)
end
vim.lsp.config('*', { capabilities = capabilities, root_markers = { '.git' } })

for _, path in ipairs(vim.fn.glob(vim.fn.stdpath('config') .. '/lsp/*.lua', false, true)) do
    local name = vim.fn.fnamemodify(path, ':t:r')
    local config = vim.lsp.config[name]
    local cmd = config and config.cmd
    if type(cmd) == 'table' and vim.fn.executable(cmd[1]) == 1 then
        vim.lsp.enable(name)
    end
end

local severity = vim.diagnostic.severity

vim.diagnostic.config({
    severity_sort = true,
    underline = true,
    -- Short notes on every line except the one you're on.
    virtual_text = { current_line = false, spacing = 4, prefix = '●' },
    -- Full messages under the current line.
    virtual_lines = { current_line = true },
    float = { border = 'rounded', source = true },
    signs = {
        text = {
            [severity.ERROR] = '⊗',
            [severity.WARN] = '⚠',
            [severity.INFO] = 'ℹ',
            [severity.HINT] = '•',
        },
    },
})

-- Neovim already maps grn (rename), gra (code action), grr (references),
-- gri (implementation), gO (symbols) and K (hover). These are the extras.
vim.api.nvim_create_autocmd('LspAttach', {
    group = vim.api.nvim_create_augroup('config_lsp_attach', { clear = true }),
    desc = 'Buffer-local LSP keys',
    callback = function(event)
        local function map(lhs, rhs, desc)
            vim.keymap.set('n', lhs, rhs, { buffer = event.buf, silent = true, desc = desc })
        end
        map('gd', vim.lsp.buf.definition, 'Go to definition')
        map('gD', vim.lsp.buf.declaration, 'Go to declaration')
        map('<leader>ca', vim.lsp.buf.code_action, 'Code action')
        map('<leader>cr', vim.lsp.buf.rename, 'Rename symbol')
        map('<leader>cd', vim.diagnostic.open_float, 'Diagnostics on this line')
        map('<leader>ck', vim.lsp.buf.signature_help, 'Signature help')
    end,
})
