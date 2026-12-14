#!/bin/sh
# lang/security.sh -- code scanners for security bugs: Semgrep (many languages) and Bandit (Python).
HERE=$(cd "$(dirname "$0")/.." && pwd)
. "$HERE/lib.sh"
. "$HERE/tools.sh"

SUMMARY='Install security scanners into your tools folder.'
parse_flags "$@"

choose "$(missing uv semgrep bandit)"
install_chosen
