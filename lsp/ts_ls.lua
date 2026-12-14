-- Types, go-to-definition and completion for JavaScript and TypeScript.
-- Lint rules and formatting come from lsp/biome.lua running next to it.
local hints = {
    -- What <leader>ti shows inline, for both languages.
    inlayHints = {
        includeInlayParameterNameHints = 'literals',
        includeInlayVariableTypeHints = true,
        includeInlayFunctionLikeReturnTypeHints = true,
    },
}

-- The server needs a TypeScript to run. A project's own node_modules/typescript wins; otherwise
-- use the copy that sh/lang/js.sh installed next to the server (<tools>/lib/node_modules).
local function use_installed_typescript(params, config)
    local root = config.root_dir
    if root and vim.uv.fs_stat(root .. '/node_modules/typescript') then
        return
    end
    local exe = vim.fn.exepath('typescript-language-server')
    if exe == '' then
        return
    end
    local lib = vim.fs.dirname(vim.fs.dirname(exe)) .. '/lib/node_modules/typescript/lib'
    if vim.uv.fs_stat(lib) then
        params.initializationOptions =
            vim.tbl_deep_extend('force', params.initializationOptions or {}, { tsserver = { path = lib } })
    end
end

return {
    cmd = { 'typescript-language-server', '--stdio' },
    before_init = use_installed_typescript,
    filetypes = { 'javascript', 'javascriptreact', 'typescript', 'typescriptreact' },
    root_markers = { 'tsconfig.json', 'jsconfig.json', 'package.json', '.git' },
    settings = { typescript = hints, javascript = hints },
}
