# Temporal SDK Workspace

This workspace contains all Temporal SDKs, samples, documentation, and the core server as git submodules. Clone once and get everything.

## Directory Layout

| Directory | Description |
|---|---|
| `temporal/` | Temporal server (core) |
| `cli/` | Temporal CLI |
| `sdk-go/` | Go SDK |
| `sdk-java/` | Java SDK |
| `sdk-python/` | Python SDK |
| `sdk-typescript/` | TypeScript SDK |
| `sdk-dotnet/` | .NET SDK |
| `samples-go/` | Go samples |
| `samples-java/` | Java samples |
| `samples-python/` | Python samples |
| `samples-ruby/` | Ruby samples |
| `samples-typescript/` | TypeScript samples |
| `samples-dotnet/` | .NET samples |
| `documentation/` | docs.temporal.io source |

## Getting Started

### Prerequisites

- [GitHub CLI](https://cli.github.com/) (`gh`) — authenticated with your GitHub account
- Git

### Clone

```bash
git clone --recursive git@github.com:yuandrew/temporal-sdk-all.git
cd temporal-sdk-all
```

### Set up fork remotes

We use a fork-based workflow: you push branches to your personal fork, then open PRs against `temporalio/`. This avoids pushing branches directly to the upstream repos.

Run the setup script to add a `fork` remote to every repo:

```bash
# Auto-detects your GitHub username from `gh auth status`
scripts/setup-forks.sh

# Or pass your username explicitly
scripts/setup-forks.sh <your-github-username>
```

This will:
1. Iterate through all git repos in this workspace
2. Create a GitHub fork under your account if one doesn't exist
3. Add it as a `fork` remote alongside the existing `origin` (which points to `temporalio/`)

After setup, each repo will have two remotes:
- `origin` — `temporalio/<repo>` (pull from here)
- `fork` — `<your-username>/<repo>` (push to here)

## Scripts

| Script | Description |
|---|---|
| `scripts/setup-forks.sh` | Add `fork` remotes to all repos in this workspace. Run once after cloning. |
| `scripts/push-to-fork.sh` | Push the current branch of a repo to your fork. |
| `scripts/update-repos.sh` | Fetch and fast-forward the default branch (main/master) in all repos. |

### Push to fork

When you're ready to open a PR, push your branch to your fork:

```bash
# From within a repo
../scripts/push-to-fork.sh

# Or from the workspace root, pass the repo directory
scripts/push-to-fork.sh samples-dotnet
```

This will push the current branch to your `fork` remote with upstream tracking set, and print the `gh pr create` command to open a PR.

### Update all repos

Fetch the latest from origin and fast-forward the default branch (main or master) in every repo. If a repo is on a feature branch, it stays on that branch — only the default branch is updated in the background.

```bash
scripts/update-repos.sh
```

### Documentation repo caveat

**Do not open PRs from a fork for the `documentation/` repo.** Fork-based PRs break Vercel preview deployments. Instead, push branches directly to `origin` for documentation changes:

```bash
cd documentation
git push origin my-branch
```

The `push-to-fork.sh` script will warn you if you try to use it in the documentation repo.

## Git Worktrees

If you work on multiple branches simultaneously, you may want to use [git worktrees](https://git-scm.com/docs/git-worktree) within individual repos. Note that the scripts in this workspace (`push-to-fork.sh`, `update-repos.sh`, etc.) do not currently support worktree layouts — they operate on the primary working directory of each submodule.

## Workflow Summary

```
1. git checkout -b my-feature        # create a branch in any repo
2. <make changes>
3. git commit
4. ../scripts/push-to-fork.sh        # push to your fork
5. gh pr create --repo temporalio/<repo>  # open PR against upstream
```
