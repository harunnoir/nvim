# shellcheck shell=sh
# lib.sh -- helpers shared by every script in sh/. Source it; never run it.
# POSIX sh only. Nothing here uses root: everything goes into one tools folder.
# The sourcing script sets HERE (the sh/ directory) before sourcing this file.

ROOT=$(cd "$HERE/.." && pwd)

# Where tools go. Two folders, so a small home session can point them at a big disk:
#   core      Neovim and its helpers (ripgrep, fd, lazygit, tree-sitter, uv)
#   language  everything sh/lang/ installs (servers, formatters, Go, Rust, Node)
# The language folder defaults to the core one, so answering Enter twice keeps one folder.
# The first install asks and remembers the answer in HOME_FILE (line 1 core, line 2
# language), which Neovim reads too. NVIM_TOOLS_HOME and NVIM_LANG_HOME in the
# environment override it.
STATE=${XDG_STATE_HOME:-$HOME/.local/state}/nvim
HOME_FILE=$STATE/tools-home

# The suggestion: the usual per-user place on Linux (bin in ~/.local/bin, data in
# ~/.local/share). Type another folder at the prompt to move it, for example onto a
# bigger disk.
default_home() {
    printf '%s/.local\n' "$HOME"
}

# use_home CORE LANGUAGE -- derive every path from the two folders.
use_home() {
    TOOLS_HOME=$1
    LANG_HOME=${2:-$1}
    CORE_BIN=$TOOLS_HOME/bin
    CORE_SHARE=$TOOLS_HOME/share
    LANG_BIN=$LANG_HOME/bin
    LANG_SHARE=$LANG_HOME/share
    if [ "$LANG_HOME" = "$HOME/.local" ]; then
        # The usual places, so an existing Rust or Go install is found.
        CARGO_HOME=${CARGO_HOME:-$HOME/.cargo}
        RUSTUP_HOME=${RUSTUP_HOME:-$HOME/.rustup}
        GOPATH=${GOPATH:-$HOME/go}
    else
        CARGO_HOME=$LANG_HOME/cargo
        RUSTUP_HOME=$LANG_HOME/rustup
        GOPATH=$LANG_HOME/go
        UV_TOOL_DIR=$LANG_HOME/uv-tools
        UV_CACHE_DIR=$LANG_HOME/cache/uv
        export UV_TOOL_DIR UV_CACHE_DIR
    fi
    export CARGO_HOME RUSTUP_HOME GOPATH
    PATH="$LANG_BIN:$GOPATH/bin:$CARGO_HOME/bin:$CORE_BIN:$PATH"
    use_dest core
}

# use_dest core|lang -- point BIN and SHARE at one of the two folders. The installers
# write to BIN and SHARE, so every item calls this first (see dest_for in tools.sh).
use_dest() {
    if [ "$1" = lang ]; then BIN=$LANG_BIN; SHARE=$LANG_SHARE; else BIN=$CORE_BIN; SHARE=$CORE_SHARE; fi
}

HOME_KNOWN=0
lang=''
if [ -n "${NVIM_TOOLS_HOME:-}" ]; then
    core=${NVIM_TOOLS_HOME%/}
    HOME_KNOWN=1
elif [ -s "$HOME_FILE" ]; then
    core=$(sed -n 1p "$HOME_FILE")
    lang=$(sed -n 2p "$HOME_FILE")
    HOME_KNOWN=1
else
    core=$(default_home)
fi
[ -n "${NVIM_LANG_HOME:-}" ] && lang=${NVIM_LANG_HOME%/}
use_home "$core" "$lang"
unset core lang

ASSUME_YES=0
DRY_RUN=0

case $(uname -s) in Linux) OS=linux ;; Darwin) OS=macos ;; *) echo "unsupported OS: $(uname -s)" >&2; exit 1 ;; esac
case $(uname -m) in x86_64 | amd64) CPU=x86_64 ;; aarch64 | arm64) CPU=arm64 ;; *) echo "unsupported CPU: $(uname -m)" >&2; exit 1 ;; esac

say() { printf '%s\n' "$*"; }
warn() { printf 'warning: %s\n' "$*" >&2; }
die() { printf 'error: %s\n' "$*" >&2; exit 1; }
has() { command -v "$1" >/dev/null 2>&1; }

usage() { printf 'Usage: %s [-y|--yes] [-n|--dry-run] [-h|--help]\n  %s\n' "$0" "${SUMMARY:-}"; }

parse_flags() {
    for arg in "$@"; do
        case $arg in
            -y | --yes) ASSUME_YES=1 ;;
            -n | --dry-run) DRY_RUN=1 ;;
            -h | --help) usage; exit 0 ;;
            *) die "unknown option: $arg (try --help)" ;;
        esac
    done
}

# ask "question?" -- succeeds on yes. Never guesses: with no terminal, the answer is no.
ask() {
    [ "$ASSUME_YES" = 1 ] && return 0
    [ -t 0 ] || return 1
    printf '%s [y/N] ' "$1"
    read -r reply
    case $reply in y | Y | yes | YES) return 0 ;; *) return 1 ;; esac
}

# ask_folder LABEL DEFAULT -- show the default, take Enter or a full path; sets FOLDER.
ask_folder() {
    while :; do
        printf '  %s [%s]: ' "$1" "$2"
        read -r reply || reply=''
        dir=${reply:-$2}
        case $dir in "~"*) dir=$HOME${dir#"~"} ;; esac
        dir=${dir%/}
        case $dir in /?*) ;; *) warn 'give a full path, like /goinfre/you/nvim-tools'; continue ;; esac
        if mkdir -p "$dir" 2>/dev/null && [ -w "$dir" ]; then FOLDER=$dir; return 0; fi
        warn "cannot write to $dir"
    done
}

# confirm_home -- on the first install, show both tool folders and let the person change
# them (Enter keeps the default). Remembers the answer. Without a terminal it only
# remembers the defaults when -y says to go ahead; a dry run never writes anything.
confirm_home() {
    [ "$HOME_KNOWN" = 1 ] && return 0
    [ "$DRY_RUN" = 1 ] && return 0
    if [ "$ASSUME_YES" != 1 ]; then
        [ -t 0 ] || return 0 # nothing will be installed, so nothing to remember
        say 'Where should tools go? Enter keeps the suggestion, or type a full path.'
        [ -d "/goinfre/${USER:-nobody}" ] && say "  (On a 42 machine, /goinfre/$USER/nvim-tools keeps your home small.)"
        ask_folder 'Neovim and its helpers' "$TOOLS_HOME"
        core=$FOLDER
        ask_folder 'Language tools (servers, formatters, compilers)' "$core"
        use_home "$core" "$FOLDER"
    fi
    mkdir -p "$STATE" && printf '%s\n%s\n' "$TOOLS_HOME" "$LANG_HOME" >"$HOME_FILE"
    HOME_KNOWN=1
    say "  Neovim tools: $TOOLS_HOME"
    say "  Language tools: $LANG_HOME  (remembered; sh/home.sh changes them)"
}

# choose "item item" -- show the plan, then set CHOSEN to what the person agrees to.
choose() {
    CHOSEN=''
    [ -n "$1" ] || { say '  nothing to install'; return 0; }
    confirm_home
    say 'Will install:'
    for item in $1; do use_dest "$(dest_for "$item")"; say "  - $item: $(describe "$item")"; done
    use_dest core
    [ "$DRY_RUN" = 1 ] && { say '  (dry run: nothing is changed)'; return 0; }
    [ "$ASSUME_YES" = 1 ] && { CHOSEN=$1; return 0; }
    [ -t 0 ] || { warn 'no terminal; run again with -y to install'; return 0; }
    printf 'Install [a]ll, choose [o]ne by one, or [n]one? [a/o/N] '
    read -r reply
    case $reply in
        a | A) CHOSEN=$1 ;;
        o | O) for item in $1; do ask "  install $item?" && CHOSEN="$CHOSEN $item"; done ;;
    esac
}

# fetch URL [FILE] -- print the page, or save it to FILE.
fetch() {
    if has curl; then
        if [ -n "${2:-}" ]; then curl -fsSL -o "$2" "$1"; else curl -fsSL "$1"; fi
    elif has wget; then
        if [ -n "${2:-}" ]; then wget -q -O "$2" "$1"; else wget -q -O - "$1"; fi
    else
        die 'curl or wget is required'
    fi
}

# release_url OWNER/REPO REGEX -- the first asset of the latest release matching REGEX.
# Asset names carry version numbers, so they are matched, never spelled out.
# GitHub's API allows only 60 anonymous requests an hour per address, and a school network
# shares one address, so the API is the last resort: the release web page has no such limit.
# Set GITHUB_TOKEN to use the API with a much higher limit.
release_url() {
    url=''
    if [ -z "${GITHUB_TOKEN:-}" ] && has curl; then
        tag=$(curl -fsSIL -o /dev/null -w '%{url_effective}' "https://github.com/$1/releases/latest" 2>/dev/null |
            sed -n 's#.*/releases/tag/##p')
        if [ -n "$tag" ]; then
            url=$(fetch "https://github.com/$1/releases/expanded_assets/$tag" 2>/dev/null |
                grep -o 'href="[^"]*/releases/download/[^"]*"' | sed 's/^href="//; s/"$//; s#^/#https://github.com/#' |
                grep -E "$2" | head -n 1)
        fi
    fi
    if [ -z "$url" ]; then
        if [ -n "${GITHUB_TOKEN:-}" ] && has curl; then
            page=$(curl -fsSL -H "Authorization: Bearer $GITHUB_TOKEN" "https://api.github.com/repos/$1/releases/latest")
        else
            page=$(fetch "https://api.github.com/repos/$1/releases/latest")
        fi
        url=$(printf '%s\n' "$page" | grep -o '"browser_download_url": *"[^"]*"' |
            sed 's/.*"\(https[^"]*\)"$/\1/' | grep -E "$2" | head -n 1)
    fi
    printf '%s\n' "$url"
}

# install_from OWNER/REPO REGEX BINARY -- put one binary from a release into BIN.
install_from() {
    url=$(release_url "$1" "$2")
    [ -n "$url" ] || { warn "no asset matching '$2' in $1 (GitHub may be rate-limiting this network; set GITHUB_TOKEN to raise the limit)"; return 1; }
    tmp=$(mktemp -d) || return 1
    fetch "$url" "$tmp/download" || { rm -rf "$tmp"; return 1; }
    case $url in
        *.tar.gz) tar -xzf "$tmp/download" -C "$tmp" ;;
        *.tar.xz) tar -xJf "$tmp/download" -C "$tmp" ;;
        *.gz) gzip -dc "$tmp/download" >"$tmp/$3" ;;
        *.zip) unzip -q "$tmp/download" -d "$tmp" ;;
        *) cp "$tmp/download" "$tmp/$3" ;; # a bare executable, like Biome's
    esac
    found=$(find "$tmp" -type f -name "$3" | head -n 1)
    [ -n "$found" ] || { warn "$3 not found inside $url"; rm -rf "$tmp"; return 1; }
    mkdir -p "$BIN" && cp "$found" "$BIN/$3" && chmod +x "$BIN/$3"
    rm -rf "$tmp"
}

# install_many OWNER/REPO REGEX BINARY... -- like install_from, for a release that holds several
# binaries (Foundry ships forge, cast, anvil and chisel together).
install_many() {
    url=$(release_url "$1" "$2")
    [ -n "$url" ] || { warn "no asset matching '$2' in $1 (GitHub may be rate-limiting this network; set GITHUB_TOKEN to raise the limit)"; return 1; }
    repo=$1; shift 2
    tmp=$(mktemp -d) || return 1
    fetch "$url" "$tmp/download" || { rm -rf "$tmp"; return 1; }
    case $url in
        *.tar.gz) tar -xzf "$tmp/download" -C "$tmp" ;;
        *.tar.xz) tar -xJf "$tmp/download" -C "$tmp" ;;
        *.zip) unzip -q "$tmp/download" -d "$tmp" ;;
        *) warn "unexpected archive type: $url"; rm -rf "$tmp"; return 1 ;;
    esac
    mkdir -p "$BIN"
    for name in "$@"; do
        found=$(find "$tmp" -type f -name "$name" | head -n 1)
        if [ -n "$found" ]; then cp "$found" "$BIN/$name" && chmod +x "$BIN/$name"; else warn "$name not found in $repo's release"; fi
    done
    rm -rf "$tmp"
}

# install_tree URL NAME RELATIVE_BINARY -- unpack a whole release into
# SHARE/NAME and link its binary into BIN (for tools that need their files).
install_tree() {
    tmp=$(mktemp -d) || return 1
    fetch "$1" "$tmp/download" || { rm -rf "$tmp"; return 1; }
    case $1 in
        *.tar.gz) tar -xzf "$tmp/download" -C "$tmp" ;;
        *.zip) unzip -q "$tmp/download" -d "$tmp" ;;
    esac
    rm "$tmp/download"
    top=$(ls "$tmp" | head -n 1)
    [ -x "$tmp/$top/$3" ] || { warn "unexpected archive layout in $1"; rm -rf "$tmp"; return 1; }
    rm -rf "${SHARE:?}/$2"
    mkdir -p "$SHARE" "$BIN"
    mv "$tmp/$top" "$SHARE/$2"
    ln -sf "$SHARE/$2/$3" "$BIN/$(basename "$3")"
    rm -rf "$tmp"
    if [ "$OS" = macos ]; then xattr -cr "$SHARE/$2" 2>/dev/null || true; fi
}
