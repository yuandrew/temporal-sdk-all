#!/usr/bin/env bash
set -euo pipefail

# Add a "fork" remote to all Temporal repos in this workspace.
# Usage: ./setup-forks.sh [github-username]
#   If no username is provided, it will be detected from `gh auth status`.

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
REPO_ROOT="$(dirname "$SCRIPT_DIR")"

if [ -n "${1:-}" ]; then
    USERNAME="$1"
else
    USERNAME=$(gh api user --jq '.login' 2>/dev/null) || true
    if [ -z "$USERNAME" ]; then
        echo "Could not detect GitHub username. Please pass it as an argument:"
        echo "  $0 <github-username>"
        exit 1
    fi
    echo "Detected GitHub username: $USERNAME"
fi

echo ""

for dir in "$REPO_ROOT"/*/; do
    name=$(basename "$dir")

    # Skip non-git directories (submodules use a .git file, not a dir)
    if [ ! -d "$dir/.git" ] && [ ! -f "$dir/.git" ]; then
        continue
    fi

    cd "$dir"

    if git remote get-url fork &>/dev/null; then
        echo "[$name] fork remote already exists: $(git remote get-url fork)"
    else
        echo -n "[$name] Adding fork remote... "
        if gh repo fork --remote --remote-name fork 2>/dev/null; then
            echo "done: $(git remote get-url fork)"
        else
            echo "failed (fork may not exist — create it at https://github.com/$(git remote get-url origin | sed 's/.*github.com[:/]//' | sed 's/\.git$//'))"
        fi
    fi
done

echo ""
echo "Done. Push branches to your fork with:"
echo "  scripts/push-to-fork.sh <repo-dir>"
