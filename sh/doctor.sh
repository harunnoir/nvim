#!/bin/sh
# doctor.sh -- report what is installed and what is missing. Changes nothing.
# Exits non-zero if something the config needs to start is missing.
HERE=$(cd "$(dirname "$0")" && pwd)
. "$HERE/lib.sh"
. "$HERE/tools.sh"

SUMMARY='Check the core tools and each language.'
parse_flags "$@"
FAILED=0

# check LABEL COMMAND required|optional HINT
check() {
    if has "$2"; then
        printf '  ok       %-16s %s\n' "$1" "$(command -v "$2")"
    else
        printf '  missing  %-16s %s\n' "$1" "$4"
        if [ "$3" = required ]; then FAILED=1; fi
    fi
}

say 'Core'
if nvim_ok; then
    printf '  ok       %-16s %s\n' neovim "$(nvim --version | head -n 1)"
else
    printf '  missing  %-16s %s\n' 'neovim 0.12+' 'run sh/install.sh'
    FAILED=1
fi
check git git required 'install with your package manager'
if has cc || has gcc || has clang; then
    printf '  ok       %-16s\n' 'C compiler'
else
    printf '  missing  %-16s %s\n' 'C compiler' 'install build-essential (or your distro equivalent)'
    FAILED=1
fi
check ripgrep rg required 'run sh/install.sh'
check fd fd required 'run sh/install.sh'
check tree-sitter tree-sitter required 'run sh/install.sh'
check lazygit lazygit optional 'run sh/install.sh (optional)'

say 'C and C++   (sh/lang/c.sh)'
check clangd clangd optional 'run sh/lang/c.sh'
check c_formatter_42 c_formatter_42 optional 'run sh/lang/c.sh'
check clang-format clang-format optional 'run sh/lang/c.sh'
check 'g++ (C++23)' g++-latest optional 'run sh/lang/c.sh and answer yes to the GCC question'
check norminette norminette optional 'run sh/lang/c.sh'

say 'Python      (sh/lang/python.sh)'
check uv uv optional 'run sh/lang/python.sh'
check basedpyright basedpyright-langserver optional 'run sh/lang/python.sh'
check flake8 flake8 optional 'run sh/lang/python.sh'
check autopep8 autopep8 optional 'run sh/lang/python.sh'
check docformatter docformatter optional 'run sh/lang/python.sh'
check ipython ipython optional 'run sh/lang/python.sh'
check ptpython ptpython optional 'run sh/lang/python.sh'

say 'Go          (sh/lang/go.sh)'
check go go optional 'run sh/lang/go.sh'
check gopls gopls optional 'run sh/lang/go.sh'
check gofumpt gofumpt optional 'run sh/lang/go.sh'

say 'Lua         (sh/lang/lua.sh)'
check stylua stylua optional 'run sh/lang/lua.sh'

say 'Rust        (sh/lang/rust.sh)'
check rustc rustc optional 'run sh/lang/rust.sh'
check cargo cargo optional 'run sh/lang/rust.sh'
check rust-analyzer rust-analyzer optional 'run sh/lang/rust.sh'
check clippy cargo-clippy optional 'run sh/lang/rust.sh'
check rustfmt rustfmt optional 'run sh/lang/rust.sh'

say 'JavaScript and TypeScript   (sh/lang/js.sh)'
check node node optional 'run sh/lang/js.sh'
check ts-server typescript-language-server optional 'run sh/lang/js.sh'
check biome biome optional 'run sh/lang/js.sh'

say 'Shell       (sh/lang/shell.sh)'
check shellcheck shellcheck optional 'run sh/lang/shell.sh'
check shfmt shfmt optional 'run sh/lang/shell.sh'
check bash-ls bash-language-server optional 'run sh/lang/shell.sh'

say 'Solidity    (sh/lang/solidity.sh)'
check forge forge optional 'run sh/lang/solidity.sh'
check solidity-ls nomicfoundation-solidity-language-server optional 'run sh/lang/solidity.sh'
check slither slither optional 'run sh/lang/solidity.sh'
check solc-select solc-select optional 'run sh/lang/solidity.sh'

say 'Security    (sh/lang/security.sh)'
check semgrep semgrep optional 'run sh/lang/security.sh'
check bandit bandit optional 'run sh/lang/security.sh'

say 'AI          (sh/lang/ai.sh)'
check opencode opencode optional 'run sh/lang/ai.sh, then :AiLogin in Neovim'

say 'Git UI      (fugit2 plugin, installed by sh/install.sh)'
if ls "$CORE_SHARE"/libgit2/lib/libgit2.so* >/dev/null 2>&1; then
    printf '  ok       %-16s %s\n' libgit2 "$CORE_SHARE/libgit2/lib"
else
    printf '  missing  %-16s %s\n' libgit2 'run sh/install.sh (it offers libgit2)'
fi

exit "$FAILED"
