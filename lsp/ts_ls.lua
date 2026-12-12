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

return {
    cmd = { 'typescript-language-server', '--stdio' },
    filetypes = { 'javascript', 'javascriptreact', 'typescript', 'typescriptreact' },
    root_markers = { 'tsconfig.json', 'jsconfig.json', 'package.json', '.git' },
    settings = { typescript = hints, javascript = hints },
}
