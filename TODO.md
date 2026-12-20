# TODO

## Done

- [x] Plugin loader accepts flat, grouped and mixed specs, per-file `config`, and reports malformed entries.
- [x] Filetype settings live in `after/ftplugin/` with `vim.opt_local`.
- [x] Languages: C, C++, Python, Go, Rust, JavaScript, TypeScript (servers, formatters, runner).
- [x] Statusline shows only what matters; details on demand with `:Tools`.
- [x] One file per language server in `lsp/`; every runtime directory exists with a small working example and a README.
- [x] `sh/lang/all.sh` installs every language with one question each; downloads avoid the GitHub API rate limit.
- [x] Shell, Solidity (Foundry), security scanners and opencode (for 99) installers; fugit2 with libgit2 in the tools folder.
- [x] Fast surround (mini.surround, visual `gs`), 99 with model picker and login helper.
- [x] Pinned Neovim, `sh/check.sh`, CI workflow, and the loader skips duplicate plugins.
- [x] Removed dead plugin files, pruned stale lockfile entries, and fixed the `<leader>pd` key collision.
- [x] Run `stylua .` once and commit; `sh/check.sh` now checks formatting.

## Next

- [ ] Confirm the GitHub workflow passes on the first push (it was written without being run).
- [ ] Tests for the loader as a script in the repo: flat, grouped, mixed, duplicate and malformed specs.
- [ ] Debugging with `nvim-dap` (codelldb for C/C++/Rust, delve for Go), only when needed.
- [ ] Notes attached to lines of code, outside the file (a bookmarks-style plugin).
- [ ] Show formatter and linter problems without interrupting typing.
- [ ] Try `punchlist.nvim` for a while; delete `lua/plugins/punchlist.lua` if it stays unused.
- [ ] Decide whether `beancount.nvim` stays.
- [ ] Keep `NVIM_TESTED` in sync with the Neovim release you actually use.
- [ ] Let installation install zk for taking notes.
- [ ] Build a better way of installing tools, like python goes to a dir and you choose where it goes for others, since i might want to use python later but have no ability of internet, so i'll need to have tools in my session instead of goinfre.
