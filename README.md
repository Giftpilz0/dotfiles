# dotfiles

[![ci](https://github.com/Giftpilz0/dotfiles/actions/workflows/ci.yml/badge.svg)](https://github.com/Giftpilz0/dotfiles/actions/workflows/ci.yml)
[![license](https://img.shields.io/badge/license-MIT-blue.svg)](LICENSE)

Fedora Workstation dotfiles (niri or labwc + DankMaterialShell) and provisioning, with chezmoi and Ansible.

## Usage

```sh
sudo dnf install -y chezmoi
chezmoi init --apply https://github.com/Giftpilz0/dotfiles.git
```

- The first init asks for git name, email, whether to install [peripheralctl](https://github.com/Giftpilz0/peripheralctl),
  the desktop, keyboard layouts and text scale; change the answers with `chezmoi init --prompt`.
- Desktop `labwc` is for people who prefer classic stacking windows: same DMS shell and keys,
  with a bottom taskbar instead of workspaces. Pick the labwc session once in the greeter.
- `just re-add` copies config changed by apps and DMS back into the repo.
- Every apply offers to run the Ansible playbook in `ansible/` (packages, COPR repos, system config).
- Colors come from the wallpaper: DMS/matugen generates them on start, along with most of `niri/dms/`.
- Apply offers to decrypt the private wallpapers if `~/.ssh/id_ed25519_general` exists.
  `just encrypt-wallpapers` converts `~/.config/wallpapers/private-*` to JPEG XL and packs them back into the repo.
- `sandbox [cmd]` runs a command (default: bash) with bubblewrap: only the current directory is writable, `$HOME` is hidden.
- Helix and vim config are copied to root (with sudo) whenever they change.
- After `ya pkg add` or `ya pkg upgrade`, run `chezmoi re-add ~/.config/yazi/package.toml`.
- `~/.claude/CLAUDE.md` imports the shared guidelines, cloned to `~/.local/share/giftpilz0-shared`.

## Development

`just deploy` applies this checkout. Run `just` for all recipes and `just check` before committing. Conventions: [Giftpilz0/shared](https://github.com/Giftpilz0/shared).

## License

[MIT](LICENSE), except the [wallpapers](chezmoi/dot_config/wallpapers/README.md).
