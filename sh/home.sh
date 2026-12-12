#!/bin/sh
# home.sh -- show where the installers put tools, or move those folders.
# Moving only changes where the next installs go; the old folders are left alone.
HERE=$(cd "$(dirname "$0")" && pwd)
. "$HERE/lib.sh"

SUMMARY='Show or change the folders the installers use for tools.'
parse_flags "$@"

size() { [ -d "$1" ] && printf '  (using %s)' "$(du -sh "$1" 2>/dev/null | cut -f1)"; }

if [ "$HOME_KNOWN" = 1 ]; then say 'Tools go to:'; else say 'No folders chosen yet. The defaults are:'; fi
say "  Neovim and its helpers: $TOOLS_HOME$(size "$TOOLS_HOME")"
say "  Language tools:         $LANG_HOME$(size "$LANG_HOME")"
if [ -n "${NVIM_TOOLS_HOME:-}${NVIM_LANG_HOME:-}" ]; then
    say 'NVIM_TOOLS_HOME / NVIM_LANG_HOME in your environment decide this; unset them to change it here.'
    exit 0
fi
[ "$DRY_RUN" = 1 ] && exit 0
[ -t 0 ] || exit 0

printf 'Choose different folders? [y/N] '
read -r reply
case $reply in y | Y | yes | YES) ;; *) exit 0 ;; esac
HOME_KNOWN=0
ASSUME_YES=0
confirm_home
say 'Tools already installed stay in the old folders. Run sh/install.sh and the sh/lang/*.sh'
say 'scripts again to install into the new ones, then delete the old folders when you like.'
