# 0002. Zero runtime dependencies

- **Status:** Accepted
- **Date:** 2026-12-15
- **Deciders:** Project maintainers

## Context

The project's purpose is to be a reference for a minimal Node.js setup. Every
dependency adds installation time, supply-chain surface, upgrade work, and
configuration that obscures the practices the project is meant to demonstrate.

## Decision

Use only Node.js built-in modules in the application and tests. Do not add
runtime dependencies; keep development-only tooling out of the project unless
it cannot be replaced by a built-in.

## Consequences

- `npm ci` is effectively instant and the lockfile stays trivial.
- Tests, CLI parsing, and file URL handling use `node:test`, `process.argv`,
  and `node:url`.
- Anything needing a real dependency belongs in the adopting project, not
  here.
- Contributors cannot reach for small utility packages as a shortcut.

## Alternatives considered

- **A test framework (Vitest/Jest)** — more features, but `node --test` covers
  the need with no install.
- **Argument-parsing libraries (yargs/commander)** — unnecessary for a single
  positional argument.
