#!/bin/sh
# lang/lua.sh -- Lua (this config is Lua): the StyLua formatter. <leader>cf and
# `stylua .` both use .stylua.toml.
HERE=$(cd "$(dirname "$0")/.." && pwd)
. "$HERE/lib.sh"
. "$HERE/tools.sh"

SUMMARY='Install the Lua formatter into your tools folder.'
parse_flags "$@"

choose "$(missing stylua)"
install_chosen
