# 0004. Dev container for local setup

- **Status:** Accepted
- **Date:** 2026-12-15
- **Deciders:** Project maintainers

## Context

"Works on my machine" failures usually come from Node.js version drift and
editor-specific tooling. A reference project should make the supported
environment executable, not just documented.

## Decision

Ship a `.devcontainer/devcontainer.json` based on the official Node.js 24
image, with git, ESLint, Prettier, and `npm install` as the create command.
Use it as the canonical local environment, while keeping plain `npm` commands
working outside it.

## Consequences

- Local Node.js matches the release workflow and container image.
- New contributors get a working environment without installing Node.js.
- The dev container duplicates some setup from the Dockerfile; the two are
  allowed to differ because they serve different purposes (editing versus
  shipping).
- Image upgrades must be coordinated with the CI matrix and `engines`.

## Alternatives considered

- **`.nvmrc` only** — lighter, but still relies on local tooling and does not
  pin editor extensions or the OS-level dependencies.
- **Nix/devbox** — reproducible and powerful, but unfamiliar to most Node.js
  contributors and heavier to adopt.
- **No environment definition** — contradicts the project's goal of
  reproducibility.
