# nvim

A small Neovim 0.12+ config. One file per feature, plain tables, nothing generated.
Neovim's own `vim.pack` fetches plugins and pins them in `nvim-pack-lock.json`.

## New machine in three commands

    git clone git@github.com:harunnoir/nvim.git ~/.config/nvim
    ~/.config/nvim/sh/install.sh        # asks before each step; add -y to skip the questions
    nvim                                # first start fetches the plugins

Cloning over SSH needs your key on GitHub first (`ssh -T git@github.com` should greet you).
The first install asks where tools should go (see "Where tools go" below); Enter keeps the defaults.

## Install

    sh/install.sh          # Neovim, core tools, libgit2, plugins; then offers the languages (asks first, no root)
    sh/lang/all.sh         # every language below, one question each: y yes, n no, a yes to the rest, s skip the rest
    sh/lang/c.sh           # C and C++  (clangd, 42 formatter, clang-format, Norminette; asks about a C++23 GCC)
    sh/lang/python.sh      # Python     (basedpyright, flake8, autopep8, docformatter, IPython, ptpython)
    sh/lang/go.sh          # Go         (Go, gopls, gofumpt)
    sh/lang/rust.sh        # Rust       (rustup, rust-analyzer, clippy, rustfmt)
    sh/lang/js.sh          # JS and TS  (Node.js, typescript-language-server, Biome)
    sh/lang/lua.sh         # Lua        (StyLua, for this config itself)
    sh/lang/shell.sh       # Shell      (bash-language-server, shellcheck, shfmt)
    sh/lang/solidity.sh    # Solidity   (Foundry: forge, cast, anvil; Solidity language server)
    sh/lang/security.sh    # Security   (Slither, solc-select, Semgrep, Bandit)
    sh/lang/ai.sh          # AI         (opencode, the tool behind 99)
    sh/check.sh            # does the config load cleanly, is it formatted (also runs in CI)
    sh/doctor.sh           # what is installed, what is missing
    sh/home.sh             # where the tools go (change the folders here)

Every script takes `-n` (show the plan only) and `-y` (do not ask). `sudo` is never used.
Tools that need your package manager (git, a C compiler) are only checked.

Downloads read GitHub's release pages, not its API, so the shared school network cannot hit the API
rate limit. If a download still fails with a 403, set `GITHUB_TOKEN=<a token>` for that run.

## Where tools go

Two folders, so a small home session can use a big disk. The first install shows a default for
each and waits; Enter keeps it, or type another full path (`~` works):

    Neovim and its helpers [/home/you/.local]:
    Language tools (servers, formatters, compilers) [/home/you/.local]:

- **Neovim and its helpers**: Neovim, ripgrep, fd, lazygit, tree-sitter, uv (`sh/install.sh`).
- **Language tools**: everything in `sh/lang/` (clangd, Go, Rust, Node, the formatters, linters).
  The second answer defaults to the first, so Enter twice keeps one folder.

The default is `~/.local`, the usual per-user place on Linux (`~/.local/bin`, `~/.local/share`).
On a 42 machine, type `/goinfre/<you>/nvim-tools` to keep your home small. Your answers are remembered in `~/.local/state/nvim/tools-home`, and Neovim reads the same file,
so it puts both folders on its `PATH` and finds the language tools even if your shell never
exported them. For your shell, `sh/install.sh` prints the `export PATH=...` line to add.

    sh/home.sh                                  # show both folders and their size, or change them
    NVIM_LANG_HOME=/some/path sh/lang/go.sh     # override one run (Neovim reads these too)
    NVIM_TOOLS_HOME=/some/path sh/install.sh

Inside a folder: `bin/` (commands), `share/` (Go, Node, clangd, Neovim), and in the language
folder also `cargo/` and `rustup/` (Rust), `go/` (`gopls`, `gofumpt`), `uv-tools/` and `cache/`
(Python tools). Changing a folder only affects later installs: rerun `sh/install.sh` and the
`sh/lang/*.sh` scripts, then delete the old folder when you like. If `/goinfre` is wiped, rerun
them to restore everything. Plugins and tree-sitter parsers stay in your home on purpose: they
are small and Neovim manages them itself.

## Layout

Every directory Neovim reads is here. `ftdetect/`, `queries/`, `doc/` and `spell/` each
have a README saying what the folder is for. Neovim itself keeps downloaded plugins and
parsers in `~/.local/share/nvim` and its state in `~/.local/state/nvim`; this repo only
holds the versioned config.

    init.lua               table of contents
    lua/config/            options, autocmds, keymaps, lsp setup, and the plugin loader
    lua/plugins/           one file per feature; every file here is loaded
    lsp/                   one file per language server; switched on when its binary exists
    after/ftplugin/        per-filetype indent and column settings (loaded last, so they win)
    after/plugin/          small features that are not plugins, loaded after plugins (run, statusline, zen, pydoc)
    spell/                 your spelling dictionary
    sh/                    installers; sh/lang/ has one script per language
    ftdetect/              file types (solidity.lua)
    queries/               treesitter query overrides (lua/folds.scm: Lua block folds)
    doc/                   your own `:help` pages (`:help config`)
    KEYS.md                every key, by group, and the file that defines it

Naming rule: a file is named for the job it does (`files.lua`, `format.lua`, `ai.lua`), not for the
plugin that does it, so you can swap the plugin and keep the file.

## Staying stable

- **Neovim is pinned.** `sh/install.sh` installs the release named by `NVIM_TESTED` in
  `sh/tools.sh` (and `.github/workflows/check.yml` tests the same one). A newer Neovim is a
  decision: try it with `NVIM_VERSION=latest sh/install.sh`, then bump `NVIM_TESTED`.
- **Plugins are pinned** by `nvim-pack-lock.json`, and nothing updates by itself.
- **Before updating plugins, commit.** If an update breaks something, restore the lockfile with
  `git checkout nvim-pack-lock.json` and check `:help vim.pack.update()` for how to return to
  the locked revisions.
- **A plugin listed in two files is added once.** The loader keeps the first version it sees and
  warns if the second asks for a different one.
- **Run `sh/check.sh`** before pushing; the GitHub workflow runs it on every push.
- **Run `stylua .`** after editing Lua (`sh/lang/lua.sh` installs it). `sh/check.sh` checks
  formatting, and `<leader>cf` formats a Lua file the same way.

## Everyday edits

| To...                    | Do this                                                         |
|--------------------------|-----------------------------------------------------------------|
| add a plugin             | create `lua/plugins/<name>.lua` (copy any file there) and restart  |
| remove a plugin          | delete its file, then `:lua vim.pack.del({ 'name' })`           |
| update plugins           | `:lua vim.pack.update()`, review, confirm; commit the lockfile  |
| add a language server    | create `lsp/<name>.lua` (copy any file there)                   |
| add a formatter / linter | `lua/plugins/format.lua` / `lua/plugins/lint.lua`               |
| add a language installer | copy `sh/lang/go.sh`, add its tools to `sh/tools.sh`            |
| add a leader group name  | the `clues` list in `lua/plugins/mini.lua`                      |

Plugins never update by themselves, so nothing changes until you ask.

## Adding a language

Five places, always in this order. Zig is the example:

1. **`sh/tools.sh`**: a `describe` line, an `install_zls` function, and an `installed` case if
   the command name has dashes or underscores (`name_with_underscore` maps to a dashed command).
2. **`sh/lang/zig.sh`**: copy `sh/lang/go.sh`, list the tool names, include a `parser_zig`.
3. **`lsp/zls.lua`**: return a table with `cmd`, `filetypes`, `root_markers` (copy `lsp/gopls.lua`).
   It switches on by itself when the binary exists.
4. **`lua/plugins/format.lua`**: `formatters_by_ft.zig = { 'zigfmt' }`. Skip this if the server formats.
5. **`after/ftplugin/zig.lua`**: indent width and `colorcolumn`.

Then add a `check` line to `sh/doctor.sh`, a row to the language table below, and run
`sh/doctor.sh` and `:checkhealth vim.lsp` from a `.zig` file to confirm the server attached.

## Troubleshooting

| Symptom | Look here |
|---|---|
| A language has no completion or errors | `sh/doctor.sh`, then `:checkhealth vim.lsp` in that file; restart Neovim after installing a server |
| Formatter does nothing | `:ConformInfo` shows which formatter ran and why not |
| A plugin fails to load at startup | the red message names the file in `lua/plugins/`; for a half-cloned plugin delete its folder in `~/.local/share/nvim/site/pack/core/opt/` and restart |
| Colors or icons look wrong | the terminal font must be a Nerd Font |
| A key does nothing | `:verbose map <key>` says who owns it |

## What each language gets

| Language   | Server (lsp/)              | Format (`<leader>cf`)      | Lint                     | Run (`<leader>r`)          |
|------------|----------------------------|----------------------------|--------------------------|----------------------------|
| C          | clangd                     | c_formatter_42             | clang-tidy, Norminette   | cc                         |
| C++        | clangd                     | clang-format (tabs, 4)     | clang-tidy               | g++-latest -std=c++23, else c++ |
| Python     | basedpyright               | autopep8, docformatter     | flake8                   | python3                    |
| Go         | gopls                      | gofumpt                    | gopls                    | go run                     |
| Rust       | rust-analyzer              | rustfmt (via the server)   | clippy (via the server)  | rustc                      |
| JS / TS    | typescript-language-server | Biome                      | Biome                    | node (TS needs Node 22.18+)|
| Shell      | bash-language-server       | shfmt                      | shellcheck               | sh                         |
| Solidity   | Nomic Foundation server    | forge fmt                  | Slither (run by hand)    | not run from the editor    |

### C++23

The system compiler on a 42 machine is old (GCC 12) and cannot be updated without root. `sh/lang/c.sh`
asks whether to install a current GCC into your language folder (about 1 GB, through micromamba);
it never installs it unless you say yes (`CXX23=1 sh/lang/c.sh -y` says yes for you). It adds two
commands, `g++-latest` and `gcc-latest`, and leaves the system compiler alone. Programs built
with them find their own newer libstdc++ through an rpath the commands add.

- `<leader>r` on a C++ buffer then compiles with `g++-latest -std=c++23`.
- In your own projects, compile with `g++-latest -std=c++23` (in a Makefile: `CXX = g++-latest`), and put
  this in the project's `.clangd` so the editor agrees (Neovim already lets clangd query that compiler):

        CompileFlags:
          Compiler: g++-latest
          Add: [-std=c++23]

- 42 modules (`cpp00` to `cpp09`) must stay on `-std=c++98`: keep `-std=c++98` in their `.clangd`.

A tool that is not installed just switches its part off; `sh/doctor.sh` lists what is missing.
A project's own `.clang-format` or `biome.json` always overrides the defaults here.

## Git UI, AI and surround

- **fugit2** (`<leader>gf` opens it, `<leader>gG` the graph) needs `libgit2`. `sh/install.sh` installs
  it into your core folder through micromamba, no root, and the config points the plugin at that copy.
  GPG signing support (GPGme) is not installed; nothing here needs it unless you sign commits with GPG.
- **99** (`<leader>9`): `sh/lang/ai.sh` installs `opencode`, then `:AiLogin` signs in (pick GitHub Copilot).
  The first `<leader>9s` asks which model to use; `:AiModel` changes it later. `s` search, `v` (visual)
  rewrites the selection, `o` open, `x` stop, `l` logs. 99 writes into `tmp/`, which is ignored globally.
- **Surround** (mini.surround): `saiw"` wraps a word, `sa_)` the line, `sd"` deletes the quotes,
  `sr"'` changes them, and in visual mode `sa"` wraps the selection. `sa` takes any motion or
  textobject. `s` is the surround prefix, so flash jump moved to `gs` (`gS` picks a syntax node).

## Run code, snippets and tasks

- **code_runner** (`<leader>e`): `<leader>er` runs the file in a floating terminal, or the detected
  project when there is one; `<leader>ef` runs the current file, `<leader>ep` the project (Make,
  Cargo, npm, go.mod, ...), and `<leader>ec` closes the runner. It knows the same languages as
  `<leader>r`. The one-key `<leader>r` still runs the selection or buffer.
- **sniprun** (`<leader>e`): `<leader>es` runs the current line, or the selection in visual mode,
  and shows the output as virtual text, no terminal. `<leader>el` toggles live mode (runs the line
  again as you type), `<leader>ei` shows the interpreters. It needs its Rust binary once; the
  plugin's installer downloads it:
  `sh ~/.local/share/nvim/site/pack/core/opt/sniprun/install.sh`. Until then `<leader>es` warns
  instead of failing.
- **overseer** (`<leader>o`): `<leader>ot` toggles the task list, `<leader>or` runs a task from a
  template (Make, Cargo, npm, VS Code tasks, ...), `<leader>oa` picks a task action, `<leader>os`
  runs a shell command as a task. Tasks keep running and keep their output in the list; nothing
  runs on its own.

## Keys

`<Space>` is the leader; pause after it for the list. Groups: `a` whole buffer,
`b` buffers, `c` code, `e` execute, `f` find, `g` git, `o` overseer, `p` python (uv),
`q` problems, `r` run (selection or buffer), `s` save (`<C-s>` saves too, in any mode),
`t` toggles, `w` windows, `x` terminal, `4` 42 school, `9` AI (99), `u` undo.
`<leader>ta` switches diagnostics and completion off and on together; `<leader>ti` shows inferred
types inline. Every key is listed in `KEYS.md`. Neovim's own LSP keys still work (`grn`, `gra`,
`grr`, `K`, `gO`).

## Rules this config follows

- A file does one thing; a plugin's keys live in its own file.
- Prefer what Neovim ships (commenting, LSP defaults, the undo tree) to a plugin.
- External tools do the work (rg, fd, formatters, linters); Neovim only calls them.
- A missing tool means that feature is off, never an error on every keystroke.
- Format with `stylua .` (settings in `.stylua.toml`).
