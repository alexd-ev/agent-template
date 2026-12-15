#!/bin/sh
# Validate a commit message against docs/git-workflow.md.
# Usage: check-commit-msg.sh <file>        (git commit-msg hook)
#        check-commit-msg.sh "message"     (ad hoc)
set -eu

msg=''
if [ "$#" -gt 0 ] && [ -f "$1" ]; then
  msg=$(grep -v '^#' "$1" | sed '/^[[:space:]]*$/d' | head -n 1) || true
else
  msg=$*
fi

if [ -z "$msg" ]; then
  echo "error: empty commit message" >&2
  exit 1
fi

# Merge, revert and autosquash commits are exempt from the format.
case "$msg" in
  Merge\ * | Revert\ \"* | fixup!\ * | squash!\ * | amend!\ *)
    echo "ok: $msg"
    exit 0
    ;;
esac

pattern='^(feat|fix|docs|test|build|ci|chore|refactor)(\([a-z0-9-]+\))?: [a-z0-9]'
if ! printf '%s\n' "$msg" | grep -Eq "$pattern"; then
  cat >&2 <<EOF
invalid commit message: $msg
expected: <type>(<scope>): <summary>
types: feat, fix, docs, test, build, ci, chore, refactor
example: feat(cli): accept a name as the first argument
EOF
  exit 1
fi

length=$(printf '%s' "$msg" | wc -c | tr -d ' ')
if [ "$length" -gt 72 ]; then
  echo "error: summary is $length characters; keep it to 72 or fewer" >&2
  exit 1
fi

case "$msg" in
  *.)
    echo "error: summary must not end with a period" >&2
    exit 1
    ;;
esac

echo "ok: $msg"
