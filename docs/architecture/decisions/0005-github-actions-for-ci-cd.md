# 0005. GitHub Actions for CI/CD

- **Status:** Accepted
- **Date:** 2026-12-15
- **Deciders:** Project maintainers

## Context

The repository is hosted on GitHub and needs a pipeline that verifies every
change and turns a version tag into a release. Running CI on a laptop is not
verification, and a pipeline that lives elsewhere adds a second place to
authenticate and maintain.

## Decision

Use GitHub Actions defined in `.github/workflows/`:

- `ci.yml` runs on pushes to `main`, pull requests, and manual dispatch,
  testing on Node.js 20, 22, and 24.
- `release.yml` runs on `v*` tags and publishes a GitHub Release.

Pin actions to major versions, grant the minimum `permissions`, and use
concurrency groups to cancel superseded runs.

## Consequences

- CI status is visible on the pull request that changes the code.
- No external CI account or secrets are needed; the default `GITHUB_TOKEN`
  authorises the release.
- Workflows are tied to GitHub as the host.
- Matrix jobs triple the test runtime, which is negligible for this project.

## Alternatives considered

- **Jenkins/GitLab CI** — capable, but adds infrastructure and does not match
  the repository host.
- **A single CI job on Node.js 24** — faster, but would not catch breaks on
  the other supported lines.
- **Release on every merge to `main`** — removes the explicit version step
  and makes versions a byproduct of commit order.
