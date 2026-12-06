#!/usr/bin/env bash
set -euo pipefail
root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
target="$HOME/.agents/skills"
mkdir -p "$target"
for skill in "$root"/.agents/skills/*; do
    [ -f "$skill/SKILL.md" ] || continue
    name="$(basename "$skill")"
    if [ -e "$target/$name" ] || [ -L "$target/$name" ]; then
        printf 'Skipping existing skill: %s\n' "$name"
    else
        cp -R "$skill" "$target/$name"
        printf 'Installed: %s\n' "$name"
    fi
done
printf 'Use global skills in repositories without matching local copies. Restart Codex if needed.\n'
