-- Shell scripts: completion, hover and diagnostics. It runs ShellCheck by itself when
-- that is installed (sh/lang/shell.sh), so no separate linter is configured.
return {
    cmd = { 'bash-language-server', 'start' },
    filetypes = { 'sh', 'bash' },
    root_markers = { '.git' },
}
