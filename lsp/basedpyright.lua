-- Python: types, completion, go-to-definition. flake8 (lua/plugins/lint.lua) adds style checks.
return {
    cmd = { 'basedpyright-langserver', '--stdio' },
    filetypes = { 'python' },
    root_markers = { 'pyproject.toml', 'uv.lock', 'setup.py', 'requirements.txt', '.git' },
    settings = {
        basedpyright = {
            analysis = {
                autoImportCompletions = true,
                -- Checking the whole project on every keystroke is too slow.
                diagnosticMode = 'openFilesOnly',
                typeCheckingMode = 'standard',
            },
        },
    },
}
