#!/bin/sh
# lang/c.sh -- C and C++: clangd, the 42 formatter (C), clang-format (C++) and Norminette.
# Optional: a current GCC for C++23 (about 1 GB), only if you say yes.
HERE=$(cd "$(dirname "$0")/.." && pwd)
. "$HERE/lib.sh"
. "$HERE/tools.sh"

SUMMARY='Install C/C++ tooling into your tools folder (and, if you ask, a current GCC for C++23).'
parse_flags "$@"

has cc || has gcc || has clang || die 'a C compiler is required (for example: sudo apt install build-essential)'
has c++ || has g++ || has clang++ || warn 'no C++ compiler found: C works, C++ will not'

# The new GCC is big, so it is never installed unless you say yes. -y skips the question
# and leaves it out; CXX23=1 with -y includes it.
want=''
if [ "${CXX23:-}" = 1 ]; then
    want=gcc_latest
elif [ -n "$(missing gcc_latest)" ]; then
    if [ "$DRY_RUN" = 1 ]; then
        say 'Optional: run without -n and answer yes to the GCC question (or CXX23=1 with -y) for C++23.'
    elif [ "$ASSUME_YES" != 1 ] && [ -t 0 ] && ask 'Also install a current GCC for C++23 (about 1 GB, no root)?'; then
        want=gcc_latest
    fi
fi

list=$(echo $(missing uv clangd c_formatter_42 clang_format norminette parser_cpp parser_make) $want)
choose "$list"
install_chosen
