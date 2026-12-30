#!/usr/bin/env bash
set -euo pipefail

msg() { printf '  \033[34m→\033[0m %s\n' "$*"; }
ok()  { printf '  \033[32m✓\033[0m %s\n' "$*"; }

missing=()
rpm -q python3-libdnf5 >/dev/null 2>&1 || missing+=(python3-libdnf5)
command -v age     >/dev/null 2>&1 || missing+=(age)
command -v gum     >/dev/null 2>&1 || missing+=(gum)
command -v ansible >/dev/null 2>&1 || missing+=(ansible)
command -v git     >/dev/null 2>&1 || missing+=(git)

[[ ${#missing[@]} -eq 0 ]] && { ok "All dependencies present."; exit 0; }
msg "Installing missing packages: ${missing[*]}"

sudo dnf install -y "${missing[@]}"
ok "Dependencies installed."
