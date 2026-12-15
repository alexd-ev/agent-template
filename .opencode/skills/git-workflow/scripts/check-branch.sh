#!/bin/sh
# Validate a branch name against docs/git-workflow.md.
# Usage: check-branch.sh [branch]   (defaults to the current branch)
set -eu

branch=${1:-}
if [ -z "$branch" ]; then
  branch=$(git rev-parse --abbrev-ref HEAD 2>/dev/null) || {
    echo "error: not a git repository or no current branch" >&2
    exit 2
  }
fi

case "$branch" in
  main)
    echo "ok: main (protected branch; land changes through a PR)"
    exit 0
    ;;
esac

if printf '%s\n' "$branch" |
  grep -Eq '^(feat|fix|docs|chore|refactor)/[a-z0-9][a-z0-9._-]*$'; then
  echo "ok: $branch"
  exit 0
fi

cat >&2 <<EOF
invalid branch: $branch
expected: <type>/<short-description>
types: feat, fix, docs, chore, refactor
example: feat/optional-name-argument
EOF
exit 1
