#!/bin/sh
# check.sh -- does this config start cleanly, and is it formatted?
# Changes nothing in your files. Exits non-zero on the first kind of problem found,
# so CI (.github/workflows/check.yml) and a pre-push habit can both rely on it.
HERE=$(cd "$(dirname "$0")" && pwd)
. "$HERE/lib.sh"
. "$HERE/tools.sh"

SUMMARY='Check that the config loads without errors, the Lua is formatted, and the scripts parse.'
parse_flags "$@"
FAILED=0

say '1/3  Neovim starts and every plugin file loads'
if ! nvim_ok; then
    warn 'Neovim 0.12+ is required; run sh/install.sh'
    exit 1
fi
# NVIM_INSTALL stops the first fetch from waiting for a keypress (CI has no keyboard).
if NVIM_INSTALL=1 nvim --headless "+lua vim.cmd(vim.g.config_plugin_errors and 'cquit' or 'qall')"; then
    say '  ok'
else
    say '  FAILED: the messages above name the file'
    FAILED=1
fi

say '2/3  Lua formatting (stylua)'
if has stylua; then
    if (cd "$ROOT" && stylua --check .); then say '  ok'; else say '  FAILED: run stylua . in the config folder'; FAILED=1; fi
else
    say '  skipped: stylua not installed (sh/lang/lua.sh)'
fi

say '3/3  Shell scripts parse'
for script in "$ROOT"/sh/*.sh "$ROOT"/sh/lang/*.sh; do
    if ! sh -n "$script"; then say "  FAILED: $script"; FAILED=1; fi
done
[ "$FAILED" = 0 ] && say '  ok'

exit "$FAILED"
