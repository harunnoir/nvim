-- Lint rules and formatting for JS/TS/JSON. Delete this file if a project of
-- yours uses ESLint or Prettier instead.
return {
    cmd = { 'biome', 'lsp-proxy' },
    filetypes = { 'javascript', 'javascriptreact', 'typescript', 'typescriptreact', 'json', 'jsonc' },
    root_markers = { 'biome.json', 'biome.jsonc', 'package.json', '.git' },
}
