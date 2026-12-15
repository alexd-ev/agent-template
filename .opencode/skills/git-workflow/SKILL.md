---
name: Git workflow
description: Use when creating branches, writing or validating commit messages, opening pull requests, or cutting releases in this repository.
---

# Git workflow

`docs/git-workflow.md` is the source of truth for branches, commits, PRs and
releases. Follow it; this skill adds deterministic checks for the parts that
are easy to get wrong.

## Validate a branch name

```bash
skill=.opencode/skills/git-workflow
sh $skill/scripts/check-branch.sh feat/optional-name-argument
sh $skill/scripts/check-branch.sh   # current branch
```

Allowed: `main`, or `<type>/<short-description>` where type is `feat`, `fix`,
`docs`, `chore` or `refactor` and the description is lower-case kebab-case.

## Validate a commit message

```bash
skill=.opencode/skills/git-workflow
sh $skill/scripts/check-commit-msg.sh .git/COMMIT_EDITMSG
sh $skill/scripts/check-commit-msg.sh "feat(cli): accept a name"
```

Checks the Conventional Commits format, the 72-character summary limit, and
the no-trailing-period rule. Merge, revert and autosquash (`fixup!`, `squash!`,
`amend!`) messages are allowed. The same script runs from the lefthook
`commit-msg` hook.

## Checklist

1. **Branch** — create `<type>/<short-description>` from up-to-date `main`;
   never commit directly to `main`.
2. **Commit** — one logical change, conventional message, imperative summary,
   body explains why.
3. **PR** — one concern, CI green on Node 22/24/26, changelog updated under
   `Unreleased` for user-facing changes, ADR added if a decision changed.
4. **Merge** — squash with a conventional PR title, then delete the branch.
5. **Release** — use the `/release` command; confirm the semver bump before any
   `npm version` or push. The tag drives the Release workflow.
6. **Hotfix** — branch from the latest tag, merge through a PR, cut a patch
   release.

## Guardrails

- Do not commit, push, tag, or force-push unless the user asks.
- Never force-push.
- Do not bypass hooks with `--no-verify` unless the failure is a hook or
  network problem, and say so in the PR.
