#!/usr/bin/env bash
set -euo pipefail

command -v dconf >/dev/null 2>&1 || exit 0

# Needs the user dbus session
[[ -n "${XDG_RUNTIME_DIR:-}" && -S "${XDG_RUNTIME_DIR}/bus" ]] || exit 0

DCONF_SETTINGS="${HOME}/.local/share/gnome-settings/dconf.ini"
[[ -f "${DCONF_SETTINGS}" ]] || exit 0

gum log --level info "Applying dconf settings…"
dconf load / < "${DCONF_SETTINGS}"
gum log --level info "dconf settings applied."
