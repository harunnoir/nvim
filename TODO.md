# TODO

## Done

- [x] Plugin loader accepts flat, grouped and mixed specs, per-file `config`, and reports malformed entries.
- [x] Filetype settings live in `after/ftplugin/` with `vim.opt_local`.
- [x] Languages: C, C++, Python, Go, Rust, JavaScript, TypeScript (servers, formatters, runner).
- [x] Statusline shows only what matters; details on demand with `:Tools`.
- [x] One file per language server in `lsp/`; every runtime directory exists, empty ones with a README.
- [x] Pinned Neovim, `sh/check.sh`, CI workflow, and the loader skips duplicate plugins.

## Next

- [ ] Run `stylua .` once and commit; until then `sh/check.sh` (and CI) fail on formatting.
- [ ] Confirm the GitHub workflow passes on the first push (it was written without being run).
- [ ] Tests for the loader as a script in the repo: flat, grouped, mixed, duplicate and malformed specs.
- [ ] Debugging with `nvim-dap` (codelldb for C/C++/Rust, delve for Go), only when needed.
- [ ] Notes attached to lines of code, outside the file (a bookmarks-style plugin).
- [ ] Show formatter and linter problems without interrupting typing.
- [ ] Try `punchlist.nvim` for a while; delete `lua/plugins/punchlist.lua` if it stays unused.
- [ ] Decide whether `beancount.nvim` stays.
