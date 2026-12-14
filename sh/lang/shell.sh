#!/bin/sh
# lang/shell.sh -- shell scripts: ShellCheck, shfmt and the bash language server.
HERE=$(cd "$(dirname "$0")/.." && pwd)
. "$HERE/lib.sh"
. "$HERE/tools.sh"

SUMMARY='Install shell script tooling into your tools folder.'
parse_flags "$@"

choose "$(missing shellcheck shfmt node bash_language_server parser_bash)"
install_chosen
