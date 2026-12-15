# 0003. Plain JavaScript, no build step

- **Status:** Accepted
- **Date:** 2026-12-15
- **Deciders:** Project maintainers

## Context

TypeScript, bundlers, and transpilers are common in production Node.js
projects, but each one inserts a build stage between source and runtime. That
stage must be duplicated in the dev container, CI, and the container image,
and it hides which files actually run.

## Decision

Write the application and tests as ECMAScript modules in plain JavaScript
(`"type": "module"`). Run source directly with Node.js; do not add a build,
transpile, or bundle step.

## Consequences

- The file that CI and Docker execute is the file a reader sees.
- No source maps, generated directories, or ignored build output.
- Type checking is not available; adopting projects that need it should add
  their own toolchain.
- Node's ESM semantics (`import.meta.url`) are used instead of `__dirname`.

## Alternatives considered

- **TypeScript with `tsc`** — better safety, but adds a build step and config
  that the reference project does not need to demonstrate.
- **TypeScript via a runtime loader** — avoids a build artefact but adds a
  dependency and startup cost.
- **CommonJS** — simpler for some tooling, but ESM is the current default for
  new Node.js projects.
