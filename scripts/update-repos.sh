#!/usr/bin/env bash
set -euo pipefail

# Update all repos: fetch origin and fast-forward the default branch (main/master).
# If a repo is on a feature branch, it stays on that branch — only the default branch is updated.

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
REPO_ROOT="$(dirname "$SCRIPT_DIR")"

for dir in "$REPO_ROOT"/*/; do
    name=$(basename "$dir")

    # Submodules use a .git file, not a dir
    if [ ! -d "$dir/.git" ] && [ ! -f "$dir/.git" ]; then
        continue
    fi

    cd "$dir"
    current=$(git branch --show-current)

    # Determine default branch (main or master)
    if git show-ref --verify --quiet refs/heads/main; then
        default_branch="main"
    elif git show-ref --verify --quiet refs/heads/master; then
        default_branch="master"
    else
        echo "[$name] skipped — no main or master branch found"
        continue
    fi

    echo -n "[$name] fetching origin... "
    git fetch origin --quiet

    if [ "$current" = "$default_branch" ]; then
        git merge --ff-only "origin/$default_branch" --quiet 2>/dev/null \
            && echo "updated $default_branch" \
            || echo "$default_branch has local changes, skipping merge"
    else
        # Update default branch without switching to it
        git fetch origin "$default_branch:$default_branch" --quiet 2>/dev/null \
            && echo "updated $default_branch (staying on $current)" \
            || echo "$default_branch diverged, skipping (staying on $current)"
    fi
done
