# shellcheck shell=sh
# tools.sh -- how each tool is described, detected and installed, without root.
# For a tool NAME there are three entries: describe, installed, and install_NAME.
# A name uses underscores where its command uses dashes (tree_sitter -> tree-sitter).
# Needs lib.sh sourced first.

rust_cpu() { if [ "$CPU" = arm64 ]; then echo aarch64; else echo x86_64; fi; }

# True when Neovim exists and is 0.12 or newer.
nvim_ok() {
    has nvim || return 1
    set -- $(nvim --version | sed -n '1s/^NVIM v\([0-9]*\)\.\([0-9]*\).*/\1 \2/p')
    [ "${1:-0}" -gt 0 ] || [ "${2:-0}" -ge 12 ]
}

describe() {
    case $1 in
        nvim)
            if has nvim; then
                echo "Neovim ${NVIM_VERSION:-v0.13.0} into $SHARE/neovim (you have $(nvim --version | head -n 1); it stays untouched)"
            else
                echo "Neovim ${NVIM_VERSION:-v0.13.0}, official release into $SHARE/neovim"
            fi ;;
        rg) echo "ripgrep, the search behind the picker (release binary into $BIN)" ;;
        fd) echo 'fd, the file finder behind the picker (release binary)' ;;
        lazygit) echo 'lazygit, git UI inside Neovim (release binary, optional)' ;;
        tree_sitter) echo 'tree-sitter CLI, builds syntax parsers (release binary)' ;;
        uv) echo "uv, installs Python tools into $BIN (release binary)" ;;
        clangd) echo "clangd, C/C++ language server (release into $SHARE/clangd)" ;;
        basedpyright) echo 'basedpyright, Python language server (via uv)' ;;
        flake8) echo 'flake8, Python linter (via uv)' ;;
        autopep8) echo 'autopep8, Python formatter (via uv)' ;;
        docformatter) echo 'docformatter, Python docstring formatter (via uv)' ;;
        norminette) echo 'norminette, the 42 style checker (via uv)' ;;
        c_formatter_42) echo 'c_formatter_42, the 42 C formatter (via uv)' ;;
        ipython) echo 'IPython, a better Python shell (via uv)' ;;
        ptpython) echo 'ptpython, a Python shell with completion (via uv)' ;;
        clang_format) echo 'clang-format, C++ formatter (via uv)' ;;
        opencode) echo 'opencode, the AI command-line tool that 99.nvim runs (release binary)' ;;
        shellcheck) echo 'ShellCheck, finds bugs in shell scripts (release binary)' ;;
        shfmt) echo 'shfmt, shell script formatter (release binary)' ;;
        bash_language_server) echo 'bash-language-server, shell completion and diagnostics (via npm)' ;;
        foundry) echo 'Foundry: forge, cast, anvil, chisel for Solidity (release binaries)' ;;
        solidity_language_server) echo 'Solidity language server from Nomic Foundation (via npm)' ;;
        slither) echo 'Slither, static analysis for Solidity smart contracts (via uv)' ;;
        solc_select) echo 'solc-select, installs and switches Solidity compiler versions (via uv)' ;;
        semgrep) echo 'Semgrep, pattern-based code scanner for security bugs in many languages (via uv)' ;;
        bandit) echo 'Bandit, security linter for Python (via uv)' ;;
        libgit2) echo "libgit2, the library the fugit2 plugin needs, from conda-forge via micromamba into $SHARE/libgit2 (no root)" ;;
        gcc_latest) echo "A current GCC with the full C++23 library, from conda-forge via micromamba, into $SHARE/gcc (about 1 GB); commands g++-latest and gcc-latest" ;;
        stylua) echo 'StyLua, the Lua formatter (release binary)' ;;
        go) echo "Go, the official release into $SHARE/go" ;;
        gopls) echo 'gopls, Go language server (go install)' ;;
        gofumpt) echo 'gofumpt, Go formatter (go install)' ;;
        rust) echo "Rust via rustup: compiler, cargo, rust-analyzer, clippy, rustfmt (into $CARGO_HOME, about 1 GB)" ;;
        node) echo "Node.js, the current LTS release into $SHARE/node" ;;
        typescript_language_server) echo 'typescript-language-server and TypeScript (via npm)' ;;
        biome) echo 'Biome, JS/TS linter and formatter (release binary)' ;;
        parser_*) echo "Tree-sitter parser '${1#parser_}', compiled locally" ;;
        *) echo "$1" ;;
    esac
}

installed() {
    case $1 in
        nvim) nvim_ok ;;
        node) has node && has npm && node -e 'process.exit(+process.versions.node.split(".")[0] >= 18 ? 0 : 1)' 2>/dev/null ;;
        tree_sitter) has tree-sitter ;;
        basedpyright) has basedpyright-langserver ;;
        clang_format) has clang-format ;;
        gcc_latest) has g++-latest ;;
        bash_language_server) has bash-language-server ;;
        foundry) has forge ;;
        solidity_language_server) has nomicfoundation-solidity-language-server ;;
        solc_select) has solc-select ;;
        libgit2) ls "$CORE_SHARE"/libgit2/lib/libgit2.so* >/dev/null 2>&1 ;;
        rust) has rustc && has cargo && has rust-analyzer ;;
        typescript_language_server) has typescript-language-server ;;
        parser_*) [ -f "${XDG_DATA_HOME:-$HOME/.local/share}/nvim/site/parser/${1#parser_}.so" ] ;; # Neovim's own data dir, not the tools folder
        *) has "$1" ;;
    esac
}

# missing NAME... -- the names that are not installed yet.
missing() {
    list=''
    for tool in "$@"; do installed "$tool" || list="$list $tool"; done
    echo $list
}

# dest_for NAME -- which folder an item goes to: core (Neovim and its helpers) or lang
# (everything installed by sh/lang/). Neovim's parsers are built by Neovim itself.
dest_for() {
    case $1 in
        nvim | rg | fd | lazygit | tree_sitter | uv | libgit2 | opencode | parser_*) echo core ;;
        *) echo lang ;;
    esac
}

# install_chosen -- install every name in CHOSEN, one at a time.
install_chosen() {
    for item in $CHOSEN; do
        use_dest "$(dest_for "$item")"
        say "==> $item"
        case $item in
            parser_*) install_parser "${item#parser_}" ;;
            *) "install_$item" ;;
        esac || warn "$item was not installed"
    done
    use_dest core
}

# --- Neovim and the tools it leans on ---------------------------------------

install_nvim() {
    case $OS-$CPU in
        linux-x86_64) asset=nvim-linux-x86_64 ;;
        linux-arm64) asset=nvim-linux-arm64 ;;
        macos-x86_64) asset=nvim-macos-x86_64 ;;
        macos-arm64) asset=nvim-macos-arm64 ;;
    esac
    # The release this config was tested with. A newer Neovim can break plugins or
    # the vim.pack API, so it is a decision, not a surprise: bump this line when
    # you have tried the new one, or run with NVIM_VERSION=latest to try it now.
    NVIM_TESTED=v0.13.0
    NVIM_VERSION=${NVIM_VERSION:-$NVIM_TESTED}
    if [ "$NVIM_VERSION" = latest ]; then
        url="https://github.com/neovim/neovim/releases/latest/download/$asset.tar.gz"
    else
        url="https://github.com/neovim/neovim/releases/download/$NVIM_VERSION/$asset.tar.gz"
    fi
    install_tree "$url" neovim bin/nvim
}

install_rg() {
    if [ "$OS" = linux ]; then re="$(rust_cpu)"'-unknown-linux-(musl|gnu)\.tar\.gz$'; else re="$(rust_cpu)"'-apple-darwin\.tar\.gz$'; fi
    install_from BurntSushi/ripgrep "$re" rg
}

install_fd() {
    if [ "$OS" = linux ]; then re="$(rust_cpu)"'-unknown-linux-(musl|gnu)\.tar\.gz$'; else re="$(rust_cpu)"'-apple-darwin\.tar\.gz$'; fi
    install_from sharkdp/fd "$re" fd
}

install_lazygit() {
    if [ "$OS" = linux ]; then name=linux; else name=darwin; fi
    install_from jesseduffield/lazygit "_${name}_${CPU}"'\.tar\.gz$' lazygit
}

install_tree_sitter() {
    if [ "$OS" = linux ]; then name=linux; else name=macos; fi
    if [ "$CPU" = arm64 ]; then arch=arm64; else arch=x64; fi
    install_from tree-sitter/tree-sitter "tree-sitter-$name-$arch"'\.gz$' tree-sitter
}

install_uv() {
    if [ "$OS" = linux ]; then re="uv-$(rust_cpu)"'-unknown-linux-(gnu|musl)\.tar\.gz$'; else re="uv-$(rust_cpu)"'-apple-darwin\.tar\.gz$'; fi
    install_from astral-sh/uv "$re" uv
}

# --- Language tools ----------------------------------------------------------

# micromamba_env DIR PACKAGE... -- a conda-forge environment in DIR, without root. micromamba
# is one binary, used here only to build the environment and then thrown away with its cache.
micromamba_env() {
    [ "$OS" = linux ] || { warn 'this is only offered on Linux'; return 1; }
    if [ "$CPU" = arm64 ]; then plat=linux-aarch64; else plat=linux-64; fi
    has bzip2 || { warn 'bzip2 is needed to unpack micromamba'; return 1; }
    env_dir=$1
    shift
    tmp=$(mktemp -d) || return 1
    fetch "https://micro.mamba.pm/api/micromamba/$plat/latest" "$tmp/mm.tar.bz2" &&
        tar -xjf "$tmp/mm.tar.bz2" -C "$tmp" bin/micromamba || { rm -rf "$tmp"; warn 'could not get micromamba'; return 1; }
    rm -rf "${env_dir:?}"
    MAMBA_ROOT_PREFIX=$SHARE/mamba "$tmp/bin/micromamba" create -y -q -p "$env_dir" \
        -c conda-forge --override-channels "$@" || { rm -rf "$tmp"; warn 'micromamba could not create the environment'; return 1; }
    rm -rf "$tmp" "${SHARE:?}/mamba" # the download cache; the environment keeps what it needs
}

# A current GCC without root, for C++23. It gets its own names, g++-latest and gcc-latest, so
# the system compiler is never replaced. The wrappers add an rpath: programs built with the
# new compiler need its newer libstdc++ at run time, not the system's old one.
install_gcc_latest() {
    env_dir=$SHARE/gcc
    micromamba_env "$env_dir" gxx || return 1
    cxx=$(ls "$env_dir"/bin/*g++ 2>/dev/null | head -n 1)
    gcc=$(ls "$env_dir"/bin/*gcc 2>/dev/null | head -n 1)
    [ -n "$cxx" ] || { warn "no g++ found in $env_dir/bin"; return 1; }
    mkdir -p "$BIN"
    for pair in "g++-latest:$cxx" "gcc-latest:$gcc"; do
        real=${pair#*:}
        [ -n "$real" ] || continue
        printf '#!/bin/sh\nexec "%s" -Wl,-rpath,"%s/lib" "$@"\n' "$real" "$env_dir" >"$BIN/${pair%%:*}"
        chmod +x "$BIN/${pair%%:*}"
    done
    has g++-latest && g++-latest --version | head -n 1
}

# libgit2 for the fugit2 plugin (core folder). Neovim loads it by path; see lua/plugins/fugit2.lua.
install_libgit2() {
    micromamba_env "$SHARE/libgit2" libgit2 || return 1
    ls "$SHARE"/libgit2/lib/libgit2.so* >/dev/null 2>&1 || { warn "libgit2.so not found in $SHARE/libgit2/lib"; return 1; }
}

install_clangd() {
    has unzip || { warn 'unzip is needed to unpack clangd'; return 1; }
    if [ "$OS" = linux ]; then
        [ "$CPU" = x86_64 ] || { warn 'clangd publishes no arm64 Linux build; install it with your package manager'; return 1; }
        re='clangd-linux-[0-9.]+\.zip$'
    else
        re='clangd-mac-[0-9.]+\.zip$'
    fi
    url=$(release_url clangd/clangd "$re")
    [ -n "$url" ] || { warn 'no clangd release asset found'; return 1; }
    install_tree "$url" clangd bin/clangd
}

# uv_tool COMMAND PACKAGE -- a Python tool in the tools folder, isolated from every project.
uv_tool() {
    has uv || { warn 'uv is required first'; return 1; }
    UV_TOOL_BIN_DIR="$BIN" uv tool install --force "$2" && has "$1"
}
install_basedpyright() { uv_tool basedpyright-langserver basedpyright; }
install_flake8() { uv_tool flake8 flake8; }
install_autopep8() { uv_tool autopep8 autopep8; }
install_docformatter() { uv_tool docformatter docformatter; }
install_ipython() { uv_tool ipython ipython; }
install_ptpython() { uv_tool ptpython ptpython; }
install_norminette() { uv_tool norminette norminette; }
install_c_formatter_42() { uv_tool c_formatter_42 c-formatter-42; }

go_tool() {
    has go || { warn 'Go is required first'; return 1; }
    go install "$1"
}
install_gopls() { go_tool golang.org/x/tools/gopls@latest; }
install_gofumpt() { go_tool mvdan.cc/gofumpt@latest; }

install_go() {
    if [ "$OS" = linux ]; then name=linux; else name=darwin; fi
    if [ "$CPU" = arm64 ]; then arch=arm64; else arch=amd64; fi
    version=$(fetch 'https://go.dev/VERSION?m=text' | head -n 1)
    case $version in go1.*) ;; *) warn 'could not read the latest Go version from go.dev'; return 1 ;; esac
    install_tree "https://go.dev/dl/$version.$name-$arch.tar.gz" go bin/go || return 1
    ln -sf "$SHARE/go/bin/gofmt" "$BIN/gofmt"
}

# opencode: the command-line AI tool 99.nvim drives. Its own install script writes to ~/.opencode
# and edits your shell profile, so the release binary is fetched here instead.
install_opencode() {
    case $OS-$CPU in
        linux-x86_64) asset=linux-x64 ;;
        linux-arm64) asset=linux-arm64 ;;
        macos-x86_64) asset=darwin-x64 ;;
        macos-arm64) asset=darwin-arm64 ;;
    esac
    # Old x86 CPUs without AVX2 need the "baseline" build.
    if [ "$asset" = linux-x64 ] && ! grep -qw avx2 /proc/cpuinfo 2>/dev/null; then asset=linux-x64-baseline; fi
    install_from anomalyco/opencode "opencode-$asset\\.(tar\\.gz|zip)\$" opencode || return 1
    # 99 writes a ./tmp folder in every project it runs in; keep that out of git everywhere.
    ignore=${XDG_CONFIG_HOME:-$HOME/.config}/git/ignore
    mkdir -p "$(dirname "$ignore")"
    grep -qx 'tmp/' "$ignore" 2>/dev/null || printf 'tmp/\n' >>"$ignore"
    say '  Next, in Neovim: :AiLogin (connect GitHub Copilot or another provider), then <leader>9s'
}

# Shell scripts: ShellCheck and shfmt are single release binaries.
install_shellcheck() {
    if [ "$CPU" = arm64 ]; then arch=aarch64; else arch=x86_64; fi
    [ "$OS" = linux ] || { warn 'ShellCheck is only fetched for Linux here; use your package manager'; return 1; }
    install_from koalaman/shellcheck "\\.linux\\.$arch\\.tar\\.xz\$" shellcheck
}

install_shfmt() {
    if [ "$OS" = linux ]; then name=linux; else name=darwin; fi
    if [ "$CPU" = arm64 ]; then arch=arm64; else arch=amd64; fi
    install_from mvdan/sh "shfmt_v[0-9.]+_${name}_${arch}\$" shfmt
}

# npm tools go under the tools folder, so their commands land in its bin/.
npm_tool() {
    has npm || { warn 'Node.js is required first'; return 1; }
    npm install -g --prefix "${BIN%/bin}" "$1" && has "$2"
}
install_bash_language_server() { npm_tool bash-language-server bash-language-server; }
install_solidity_language_server() { npm_tool @nomicfoundation/solidity-language-server nomicfoundation-solidity-language-server; }

# Foundry: forge (build/test), cast (talk to chains), anvil (local chain), chisel (REPL).
install_foundry() {
    if [ "$OS" = linux ]; then name=linux; else name=darwin; fi
    if [ "$CPU" = arm64 ]; then arch=arm64; else arch=amd64; fi
    install_many foundry-rs/foundry "foundry_v[0-9.]+_${name}_${arch}\\.tar\\.gz\$" forge cast anvil chisel
    has forge
}

install_slither() { uv_tool slither slither-analyzer; }
install_solc_select() { uv_tool solc-select solc-select; }
install_semgrep() { uv_tool semgrep semgrep; }
install_bandit() { uv_tool bandit bandit; }

# Rust through rustup, with the pieces an editor needs. rustup's own installer
# is used as-is; --no-modify-path keeps it away from your shell profile.
install_rust() {
    tmp=$(mktemp -d) || return 1
    fetch https://sh.rustup.rs "$tmp/rustup-init.sh" || { rm -rf "$tmp"; return 1; }
    sh "$tmp/rustup-init.sh" -y --no-modify-path --profile minimal \
        -c rust-src,rustfmt,clippy,rust-analyzer || { rm -rf "$tmp"; return 1; }
    rm -rf "$tmp"
    case $CARGO_HOME in
        "$HOME"/.cargo) ;;
        *)
            say "  Rust lives in $CARGO_HOME. Neovim finds it by itself; for your shell, add to ~/.bashrc:"
            say "    export CARGO_HOME=$CARGO_HOME"
            say "    export RUSTUP_HOME=$RUSTUP_HOME"
            say "    export PATH=\"\$CARGO_HOME/bin:\$PATH\"" ;;
    esac
}

# Node.js: the newest LTS release, unpacked into the tools folder.
install_node() {
    if [ "$OS" = linux ]; then name=linux; else name=darwin; fi
    if [ "$CPU" = arm64 ]; then arch=arm64; else arch=x64; fi
    version=$(fetch https://nodejs.org/dist/index.json | tr '{' '\n' | grep -m 1 '"lts":"' |
        sed 's/.*"version":"\(v[^"]*\)".*/\1/')
    [ -n "$version" ] || { warn 'could not read the latest Node.js LTS version'; return 1; }
    install_tree "https://nodejs.org/dist/$version/node-$version-$name-$arch.tar.gz" node bin/node || return 1
    ln -sf "$SHARE/node/bin/npm" "$BIN/npm"
    ln -sf "$SHARE/node/bin/npx" "$BIN/npx"
}

# Global npm packages go under the tools folder (not into the Node.js folder), so their
# commands land in its bin/ next to everything else.
install_typescript_language_server() {
    has npm || { warn 'Node.js is required first'; return 1; }
    npm install -g --prefix "${BIN%/bin}" typescript typescript-language-server && has typescript-language-server
}

install_biome() {
    if [ "$OS" = linux ]; then name=linux; else name=darwin; fi
    if [ "$CPU" = arm64 ]; then arch=arm64; else arch=x64; fi
    install_from biomejs/biome "biome-$name-$arch"'$' biome
}

install_clang_format() { uv_tool clang-format clang-format; }

install_stylua() {
    has unzip || { warn 'unzip is needed to unpack StyLua'; return 1; }
    if [ "$OS" = linux ]; then name=linux; else name=macos; fi
    if [ "$CPU" = arm64 ]; then arch=aarch64; else arch=x86_64; fi
    install_from JohnnyMorganz/StyLua "stylua-$name-$arch"'\.zip$' stylua
}

# install_parser LANGUAGE -- ask Neovim's nvim-treesitter to build a parser.
install_parser() {
    has nvim || { warn 'Neovim is needed to build parsers'; return 1; }
    has tree-sitter || { warn 'the tree-sitter CLI is needed; run sh/install.sh first'; return 1; }
    has cc || has gcc || has clang || { warn 'a C compiler is needed to build parsers'; return 1; }
    NVIM_INSTALL=1 nvim --headless "+lua require('nvim-treesitter').install({ '$1' }):wait(300000)" +qa
}
