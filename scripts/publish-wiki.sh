#!/usr/bin/env bash
set -euo pipefail

repository_root="$(git rev-parse --show-toplevel)"
if [[ "$(git -C "$repository_root" branch --show-current)" != main ]]; then
    printf '%s\n' 'Execute a publicação a partir da branch main.' >&2
    exit 1
fi

wiki_workspace="$(mktemp -d)"
trap 'rm -rf -- "$wiki_workspace"' EXIT
wiki_path="$wiki_workspace/wiki"
wiki_url='https://github.com/natliaraujo/IP-digital-Neuko-Grupo-7a.wiki.git'

git_with_github() {
    git -c credential.helper= -c 'credential.helper=!gh auth git-credential' "$@"
}

git_with_github clone -- "$wiki_url" "$wiki_path"
git -C "$repository_root" archive HEAD docs/wiki | tar -x -C "$wiki_workspace"

for page in "$wiki_workspace"/docs/wiki/*.md; do
    # GitHub Wiki resolves the page name without the Markdown file extension.
    sed -E 's/\]\(([A-Za-z0-9_-]+)\.md(#[^)]*)?\)/](\1\2)/g' "$page" > "$wiki_path/${page##*/}"
done

git -C "$wiki_path" add -- "*.md"
if git -C "$wiki_path" diff --cached --quiet; then
    printf '%s\n' 'A Wiki já está atualizada.'
    exit 0
fi

author_name="$(git -C "$repository_root" config user.name)"
author_email="$(git -C "$repository_root" config user.email)"
git -C "$wiki_path" -c "user.name=$author_name" -c "user.email=$author_email" commit -m 'docs: sincronizar guias do IP digital - Neuko - Grupo 7a'
git_with_github -C "$wiki_path" push origin HEAD
