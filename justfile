set shell := ["bash", "-euo", "pipefail", "-c"]

# List recipes
default:
    @just --list --unsorted

# Repo-local collections for ansible-lint, so linting doesn't touch ~/.ansible
export ANSIBLE_COLLECTIONS_PATH := justfile_directory() / ".ansible/collections"

# Run all linters and formatters (pre-commit); CI runs this too
lint *args:
    uvx --from ansible-core ansible-galaxy collection install -r ansible/requirements.yaml -p .ansible/collections >/dev/null
    pre-commit run --all-files {{args}}

# Definition of done
check: lint

# Apply this checkout with chezmoi (also runs the Ansible playbook)
deploy *args:
    chezmoi --source {{justfile_directory()}} apply {{args}}

# Copy config changed by apps and DMS back into the repo
re-add:
    chezmoi --source {{justfile_directory()}} re-add
    if chezmoi --source {{justfile_directory()}} data | jq -e '(.desktop // "niri") == "niri" and (.textScale // "1.0") == "1.0"' >/dev/null; then \
        cp ~/.config/dms/settings.json {{justfile_directory()}}/chezmoi/.chezmoitemplates/dms-settings.json; \
    else \
        echo "Skipped DMS settings: generated here (labwc or text scale), save them on a niri machine"; \
    fi

# Encrypt ~/.config/wallpapers/private-* into the repo with the SSH key
encrypt-wallpapers:
    cd ~/.config/wallpapers && tar -c --owner=0 --group=0 private-* \
        | age -R ~/.ssh/id_ed25519_general.pub -o {{justfile_directory()}}/chezmoi/dot_config/wallpapers/private.tar.age
