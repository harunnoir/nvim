#!/bin/sh
# lang/js.sh -- JavaScript and TypeScript: Node.js, the language server and Biome.
HERE=$(cd "$(dirname "$0")/.." && pwd)
. "$HERE/lib.sh"
. "$HERE/tools.sh"

SUMMARY='Install JavaScript/TypeScript tooling into your tools folder.'
parse_flags "$@"

choose "$(missing node typescript_language_server biome parser_javascript parser_typescript parser_tsx parser_json)"
install_chosen
