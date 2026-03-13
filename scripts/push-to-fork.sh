#!/usr/bin/env bash
set -euo pipefail

# Push the current branch to your personal fork.
# Usage: ./push-to-fork.sh [repo-dir]
#   repo-dir: optional, defaults to current directory

dir="${1:-.}"
cd "$dir"

# Ensure we're in a git repo
if ! git rev-parse --is-inside-work-tree &>/dev/null; then
    echo "Error: not a git repository: $dir" >&2
    exit 1
fi

branch=$(git branch --show-current)
if [ -z "$branch" ]; then
    echo "Error: detached HEAD, checkout a branch first" >&2
    exit 1
fi

# Warn if this is the documentation repo — fork PRs break Vercel preview
origin_url=$(git remote get-url origin 2>/dev/null || echo "")
if echo "$origin_url" | grep -q "temporalio/documentation"; then
    echo "WARNING: This is the documentation repo. PRs from forks will not get Vercel preview deployments." >&2
    echo "Push directly to origin instead: git push origin $branch" >&2
    read -rp "Continue pushing to fork anyway? [y/N] " confirm
    if [[ ! "$confirm" =~ ^[Yy]$ ]]; then
        exit 0
    fi
fi

# Add fork remote if it doesn't exist
if ! git remote get-url fork &>/dev/null; then
    echo "Adding fork remote via gh..."
    gh repo fork --remote --remote-name fork
fi

echo "Pushing $branch to fork..."
git push fork "$branch" -u

echo ""
echo "Done. Create a PR with:"
echo "  gh pr create --repo $(git remote get-url origin | sed 's/.*github.com[:/]//' | sed 's/\.git$//' ) --head yuandrew:$branch"
