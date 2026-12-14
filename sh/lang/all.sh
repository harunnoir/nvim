#!/bin/sh
# lang/all.sh -- set up programming languages one after another. For each one you answer:
#   y  yes, this one      n  no, skip it      a  yes to this and every one left
#   s  skip this and every one left (also "none")
# -y installs every language without asking; -n only shows what each would do.
HERE=$(cd "$(dirname "$0")/.." && pwd)
. "$HERE/lib.sh"
. "$HERE/tools.sh"

SUMMARY='Ask about every language in turn (yes, no, all, none); -y installs all of them.'
parse_flags "$@"

LANGS='c python go rust js lua shell solidity security ai'

about() {
    case $1 in
        c) echo 'C and C++ (clangd, clang-format, 42 formatter, Norminette)' ;;
        python) echo 'Python (basedpyright, flake8, formatters, IPython)' ;;
        go) echo 'Go (Go, gopls, gofumpt)' ;;
        rust) echo 'Rust (rustup, rust-analyzer, clippy; about 1 GB)' ;;
        js) echo 'JavaScript and TypeScript (Node.js, language server, Biome)' ;;
        lua) echo 'Lua (the StyLua formatter)' ;;
        shell) echo 'Shell scripts (ShellCheck, shfmt, language server)' ;;
        solidity) echo 'Solidity and smart contracts (Foundry, language server, Slither)' ;;
        security) echo 'Security scanners (Semgrep, Bandit)' ;;
        ai) echo 'AI assistant for 99.nvim (the opencode tool)' ;;
    esac
}

mode=ask
if [ "$ASSUME_YES" = 1 ] || [ "$DRY_RUN" = 1 ]; then
    mode=all
elif [ ! -t 0 ]; then
    warn 'no terminal; run with -y to install every language'
    exit 0
fi

# Ask for the tool folders once here, so the per-language scripts below do not.
confirm_home

[ "$mode" = ask ] && say 'For each language: [y]es, [n]o, [a]ll the rest, [s]kip the rest.'
dry=''
[ "$DRY_RUN" = 1 ] && dry=-n
failed=''

for lang in $LANGS; do
    [ "$mode" = skip ] && break
    if [ "$mode" = ask ]; then
        printf '%s? [y/n/a/s] ' "$(about "$lang")"
        read -r reply || reply=s
        case $reply in
            y | Y | yes | YES) ;;
            a | A | all) mode=all ;;
            s | S | none | nl | NL) mode=skip; continue ;;
            *) continue ;;
        esac
    else
        say "== $(about "$lang")"
    fi

    # The current GCC for C++23 is big, so it is always its own question (or CXX23=1).
    cxx23=${CXX23:-}
    if [ "$lang" = c ] && [ -z "$cxx23" ] && [ "$ASSUME_YES" != 1 ] && [ "$DRY_RUN" != 1 ] && [ -t 0 ] &&
        [ -n "$(missing gcc_latest)" ] && ask '  Also a current GCC for C++23 (about 1 GB)?'; then
        cxx23=1
    fi

    CXX23=$cxx23 sh "$HERE/lang/$lang.sh" -y $dry || failed="$failed $lang"
done

if [ -n "$failed" ]; then
    warn "these did not finish:$failed (run sh/lang/<name>.sh again to see why)"
fi
say 'Done. sh/doctor.sh shows what is installed.'
