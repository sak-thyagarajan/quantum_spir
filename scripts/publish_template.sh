#!/usr/bin/env bash
# Creates a NEW private personal GitHub repository. Run only on the generic template.
set -euo pipefail
root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$root"
export GH_HOST=github.com
for command in git gh python3; do
    command -v "$command" >/dev/null || { printf 'Missing command: %s\n' "$command" >&2; exit 1; }
done
python3 scripts/check_template.py
gh auth status --hostname github.com
owner="$(gh api --hostname github.com user --jq .login)"
repo="crypto_research_template"
full="$owner/$repo"
if git rev-parse --show-toplevel >/dev/null 2>&1; then
    [ "$(git rev-parse --show-toplevel)" = "$root" ] || { echo 'Template is nested inside another Git repository. Move it outside first.' >&2; exit 1; }
    if [ -n "$(git remote)" ]; then
        echo 'A Git remote already exists. Inspect it instead of running this script again.' >&2
        exit 1
    fi
    if git rev-parse --verify HEAD >/dev/null 2>&1; then
        echo 'Existing commits found. Review them and publish manually to avoid sharing unrelated history.' >&2
        exit 1
    fi
fi
if gh repo view "$full" >/dev/null 2>&1; then
    printf 'Repository %s already exists. Nothing was overwritten.\n' "$full" >&2
    exit 1
fi
manifest="scripts/template_files.txt"
while IFS= read -r file; do
    [ -f "$file" ] || { printf 'Missing template file: %s\n' "$file" >&2; exit 1; }
done < "$manifest"
printf '\nTarget: https://github.com/%s (PRIVATE, personal account)\n' "$full"
printf 'Use this only with the generic template and after reviewing its contents.\n'
printf 'Type the GitHub username %s to confirm: ' "$owner"
read -r confirmation
[ "$confirmation" = "$owner" ] || { echo 'Cancelled.'; exit 1; }
if [ ! -e .git ]; then git init -b main; fi
git var GIT_AUTHOR_IDENT >/dev/null || { echo 'Configure Git user.name and user.email first.' >&2; exit 1; }
git var GIT_COMMITTER_IDENT >/dev/null || exit 1
if ! git diff --cached --quiet; then
    echo 'Existing staged files found. Review and unstage them before publishing.' >&2
    exit 1
fi
while IFS= read -r file; do git add -- "$file"; done < "$manifest"
printf '\nReview staged files:\n'
git diff --cached --stat
printf '\nType PUBLISH to create the private repository and upload these files: '
read -r publish
[ "$publish" = PUBLISH ] || { echo 'Cancelled. Files remain staged locally.'; exit 1; }
git commit -m "Initial theoretical cryptography research template"
if ! gh repo create "$full" --private --source=. --remote=origin --push; then
    printf 'Creation or push did not complete. Inspect gh repo view %s and git remote -v before continuing.\n' "$full" >&2
    exit 1
fi
if ! gh repo edit "$full" --template; then
    printf 'Repository was created. Enable Template repository manually in Settings > General, or run gh repo edit %s --template.\n' "$full" >&2
    exit 1
fi
gh repo view "$full" --json url,isPrivate,isTemplate
printf 'Use the template URL above to create a separate private project repository.\n'
