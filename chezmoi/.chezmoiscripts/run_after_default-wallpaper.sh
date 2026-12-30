#!/usr/bin/env bash
set -euo pipefail

# Only on a fresh machine; DMS generates the colors from it
SESSION="${XDG_STATE_HOME:-${HOME}/.local/state}/dms/session.json"
[[ -e "${SESSION}" ]] && exit 0
mkdir -p "${SESSION%/*}"
printf '{"configVersion": 8, "wallpaperPath": "%s"}\n' "${HOME}/.config/wallpapers/1.jxl" > "${SESSION}"
