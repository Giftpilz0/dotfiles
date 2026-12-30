#!/usr/bin/env bash
set -euo pipefail

command -v fc-cache >/dev/null 2>&1 || exit 0

gum spin --spinner dot --title "Rebuilding font cache…" -- \
    fc-cache -f "${HOME}/.local/share/fonts"

gum log --level info "Font cache rebuilt."
