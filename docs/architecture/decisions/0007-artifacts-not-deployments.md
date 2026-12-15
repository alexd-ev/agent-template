# 0007. Publish artifacts, not deployments

- **Status:** Accepted
- **Date:** 2026-12-15
- **Deciders:** Project maintainers

## Context

"CD" usually implies pushing code to a running environment. This project has
no servers, no cloud account, and no domain; inventing one would add secrets
and infrastructure that obscure the pipeline itself.

## Decision

Treat continuous delivery as producing immutable, verifiable artifacts: a
GitHub Release containing an `npm pack` tarball, plus the container image
recipe. Do not deploy to any environment.

## Consequences

- The release workflow needs only `contents: write`; no environment secrets
  are configured.
- The pipeline is fully reproducible for anyone who forks the repository.
- Adopting projects must add their own deployment workflow, likely triggered
  by `release: published`.
- The tarball is not published to a registry; it is attached to the release.

## Alternatives considered

- **Publish to npm** — requires an account, token, and package name that
  would conflict with real packages.
- **Deploy to a cloud host** — out of scope for a demo app and would require
  credentials in CI.
- **Push the image to a registry (GHCR)** — a reasonable next step, but the
  image is a demonstration rather than a deliverable.
