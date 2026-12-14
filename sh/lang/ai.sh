#!/bin/sh
# lang/ai.sh -- the opencode tool that 99.nvim runs (<leader>9 in Neovim).
HERE=$(cd "$(dirname "$0")/.." && pwd)
. "$HERE/lib.sh"
. "$HERE/tools.sh"

SUMMARY='Install opencode, the AI tool behind 99.nvim, into your tools folder.'
parse_flags "$@"

choose "$(missing opencode)"
install_chosen
