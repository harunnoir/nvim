#!/bin/sh
# lang/solidity.sh -- Solidity and smart contracts: Foundry, the language server, Slither and solc-select.
HERE=$(cd "$(dirname "$0")/.." && pwd)
. "$HERE/lib.sh"
. "$HERE/tools.sh"

SUMMARY='Install Solidity and smart-contract tooling into your tools folder.'
parse_flags "$@"

choose "$(missing node uv foundry solidity_language_server slither solc_select parser_solidity)"
install_chosen
