# Git workflow

How changes move from a branch to a release. The short version: trunk-based
development, conventional commits, squash merges, and tags as the only source
of releases.

## Branches

`main` is the only long-lived branch and is always releasable. Every change
lands through a short-lived branch, even for a single maintainer:

| Prefix | Use |
| --- | --- |
| `feat/` | New behaviour |
| `fix/` | Bug fix |
| `docs/` | Documentation only |
| `chore/` | Tooling, dependencies, CI |
| `refactor/` | Internal change with no behaviour change |

```bash
git switch -c feat/optional-greeting-arg main
```

Keep branches small and rebase them on `main` rather than merging `main`
back into them. Delete the branch after it merges.

## Commits

Use [Conventional Commits](https://www.conventionalcommits.org/) so history
reads as a changelog and Dependabot's prefixed commits fit in:

```text
<type>(<scope>): <summary>
```

- **Types:** `feat`, `fix`, `docs`, `test`, `build`, `ci`, `chore`,
  `refactor`.
- **Scope** is optional; use the area touched (`cli`, `deps`, `devcontainer`,
  `docker`, `release`).
- **Summary** is imperative, lower case, and under 72 characters.
- The body explains *why*, wrapped at 72 characters, when the summary is not
  enough.

Examples:

```text
feat(cli): accept a name as the first argument
ci: test on node 26
chore(deps): bump actions/setup-node from 6 to 7
docs(adr): record the artifacts-not-deployments decision
```

## Pull requests

1. Push the branch and open a PR against `main`; the template sets the format.
2. CI must be green on Node.js 22, 24, and 26. Run `act -j test` locally if
   you want the same result before pushing.
3. Keep the PR to one concern. Move drive-by fixes to their own PR.
4. A single maintainer may merge their own PR once CI passes; with more
   maintainers, require one approving review.
5. **Squash merge** with a conventional title — on a squash merge the PR
   title becomes the commit on `main`, so it must follow the commit format.
6. Delete the branch.

Direct pushes to `main` are not part of the workflow. `main` is protected:
the `Node 22`, `Node 24` and `Node 26` checks are required, force pushes and
deletions are blocked, and history is linear. The required check names follow
the CI matrix, so changing the matrix means updating branch protection too.

## Local checks

The pre-commit and pre-push hooks cover most of this (see `lefthook.yml`),
but you can run everything explicitly:

```bash
npm test
npx --yes markdownlint-cli2 "**/*.md" "#node_modules"
act -j test                 # optional: run CI locally
```

Do not bypass hooks with `--no-verify` unless the failure is a hook or
network problem, and say so in the PR.

## Releases

Releases are cut from `main` and identified by a tag; nothing is deployed.

1. Ensure `main` is green and the tree is clean.
2. Move the `Unreleased` entries in [CHANGELOG.md](../CHANGELOG.md) into a
   new version section with today's date.
3. Bump the version and create the tag in one step:

   ```bash
   npm version patch   # or minor / major
   git push --follow-tags
   ```

4. The `Release` workflow re-runs the tests, checks that the tag matches
   `package.json#version`, packs the tarball, and publishes the GitHub
   Release with generated notes.

Versioning follows [semver](https://semver.org/): `patch` for fixes, `minor`
for backwards-compatible features, `major` for breaking changes. Tags are
`v`-prefixed (`v1.2.0`); the release workflow rejects a tag that does not
match the manifest.

### Hotfixes

Branch from the latest tag, fix, merge to `main` through the normal PR flow,
and cut a `patch` release. There is no separate maintenance branch while the
project has a single supported line.

## Automation

- **Dependabot** opens grouped update PRs every Monday; merge them after CI
  passes, using the conventional commit title it generates.
- **Release workflow** is the only writer of release artifacts.
- **Branch protection** on `main` requires the CI matrix checks, blocks force
  pushes and deletions, and requires linear history and PRs.
