#!/bin/sh
# lang/rust.sh -- Rust: rustup with the compiler, cargo, rust-analyzer, clippy and rustfmt.
HERE=$(cd "$(dirname "$0")/.." && pwd)
. "$HERE/lib.sh"
. "$HERE/tools.sh"

SUMMARY='Install the Rust toolchain (about 1 GB) into your tools folder.'
parse_flags "$@"

has cc || has gcc || has clang || die 'a C compiler is required: cargo links with it (for example: sudo apt install build-essential)'

choose "$(missing rust parser_rust)"
install_chosen
