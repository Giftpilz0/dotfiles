#!/usr/bin/env bash
set -euo pipefail

command -v systemctl >/dev/null 2>&1 || exit 0

# Needs the user dbus session
[[ -n "${XDG_RUNTIME_DIR:-}" && -S "${XDG_RUNTIME_DIR}/bus" ]] || exit 0

gum log --level info "Enabling user services…"

# gvfs starts GNOME's ssh agent even when disabled, and it takes over SSH_AUTH_SOCK
if [[ "$(systemctl --user is-enabled gcr-ssh-agent.socket 2>/dev/null)" != masked ]]; then
    systemctl --user mask --now gcr-ssh-agent.socket gcr-ssh-agent.service >/dev/null 2>&1 || true
    systemctl --user set-environment SSH_AUTH_SOCK="${XDG_RUNTIME_DIR}/ssh-agent.socket"
fi

systemctl --user enable --now ssh-agent.socket >/dev/null 2>&1 || true
systemctl --user enable --now dms.service dsearch.service >/dev/null 2>&1 || true

gum log --level info "User services enabled."
