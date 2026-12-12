#!/bin/sh
# lang/go.sh -- Go: the toolchain, gopls and gofumpt.
HERE=$(cd "$(dirname "$0")/.." && pwd)
. "$HERE/lib.sh"
. "$HERE/tools.sh"

SUMMARY='Install Go and its tools into your tools folder.'
parse_flags "$@"

# Go comes first in the list: gopls and gofumpt are built with it.
choose "$(missing go gopls gofumpt parser_go parser_gomod)"
install_chosen
