# 0006. Minimal container image

- **Status:** Accepted
- **Date:** 2026-12-15
- **Deciders:** Project maintainers

## Context

The application needs a container image that demonstrates production habits
without turning the repository into a Docker tutorial. Two failure modes are
common: images that run as root with a shell entrypoint, and multi-stage
over-engineering for an app with no dependencies.

## Decision

Use a single-stage `node:24-alpine` image that:

- copies the manifest and lockfile first, then runs `npm ci --omit=dev`,
- copies only `index.js` as application source,
- runs as the built-in unprivileged `node` user,
- uses an exec-form `ENTRYPOINT ["node", "index.js"]`.

## Consequences

- The image is ~3 MB larger than the base, and dependency installs are cached.
- The process receives signals directly and arguments pass through to the CLI.
- Alpine's musl libc can differ from glibc-based environments; no native
  modules are present here, so the risk is theoretical.
- A multi-stage build would save little today but can be introduced if build
  tooling or `devDependencies` are ever added.

## Alternatives considered

- **`node:24` Debian image** — closer to glibc environments, ~4x larger.
- **Distroless** — smaller attack surface, but more awkward to inspect and
  still ships Node.js.
- **Multi-stage with a separate build stage** — pointless with no build step.
